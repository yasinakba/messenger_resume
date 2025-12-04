import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class ChatController extends GetxController {
     final now = DateTime.now();
  final SoLoud soLoud = SoLoud.instance;
  final messageController = TextEditingController();
  // Audio state management
  final Rx<Duration> duration = Duration.zero.obs;
  final Rx<Duration> position = Duration.zero.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isLoading = false.obs;
// ... existing variables ...

  // NEW: Track which file is playing
  final RxString currentAudioUrl = ''.obs;


  AudioSource? _activeAudioSource;
  SoundHandle? _activeSoundHandle;

  @override
  void onInit() {
    super.onInit();
    _initializeSoLoud();
  }

  // Best practice: clean up resources when the controller is closed
  @override
  void onClose() {
    stopAudio(); // Stop any playing sound
    soLoud.deinit(); // De-initialize the SoLoud engine
    super.onClose();
  }

  /// Initializes the SoLoud engine.
  /// Initializes the SoLoud engine.
  Future<void> _initializeSoLoud() async {
    await soLoud.init().then((_) {
      print("SoLoud engine initialized.");

      // START FIX: Use a periodic timer to update the position for the UI
      // flutter_soloud doesn't provide a continuous stream of position updates.
      Stream.periodic(const Duration(milliseconds: 100)).listen((_) {
        // Only check position if a sound is supposed to be playing
        if (_activeSoundHandle != null && isPlaying.value) {
          try {
            // Check if the sound handle is still valid
            final isValid = soLoud.getIsValidVoiceHandle(_activeSoundHandle!);

            if (isValid) {
              // Get the current playback time of the active handle
              final currentPosition = soLoud.getPosition(_activeSoundHandle!);
              position.value = currentPosition;

              // Check if the sound has finished playing
              if (position.value >= duration.value && duration.value > Duration.zero) {
                stopAudio();
              }
            } else {
              // Sound has finished or became invalid, so stop it
              stopAudio();
            }
          } catch (e) {
            // Handle potential errors if the handle becomes invalid abruptly
            print("Error getting position: $e");
            stopAudio();
          }
        }
      });
      // END FIX
    });
  }

  /// Plays an audio file from Flutter's asset bundle.
  ///
  /// In a real app, you would pass a path or URL.
  /// Plays an audio file from Flutter's asset bundle.
  Future<void> playAudioFromAsset(String assetPath) async {// Stop any previously playing audio
    if (isPlaying.value) {
      await stopAudio();
    }

    isLoading.value = true;

    try {
      // Load the audio file from assets
      final source = await soLoud.loadAsset(assetPath);
      _activeAudioSource = source;

      // FIX: Use soLoud.getLength(source) instead of source.duration
      duration.value = soLoud.getLength(source);

      // Play the loaded sound
      final handle = await soLoud.play(source);
      _activeSoundHandle = handle;

      isPlaying.value = true;
    } catch (e) {
      print("Error playing audio: $e");
      Get.snackbar("Audio Error", "Could not play the audio file.");
    } finally {
      isLoading.value = false;
    }
  }


  /// Toggles between play and pause for the current audio.
  Future<void> togglePlayPause() async {
    if (_activeSoundHandle == null) return;

    // Get the current pause state
    final isPaused = soLoud.getPause(_activeSoundHandle!);
    // Toggle the pause state (remove 'await')
    soLoud.setPause(_activeSoundHandle!, !isPaused);

    // Update local state
    isPlaying.value = isPaused; // isPlaying is true if it *was* paused
  }


  /// Stops the currently playing audio and resets the state.
  Future<void> stopAudio() async {
    if (_activeSoundHandle != null) {
      await soLoud.stop(_activeSoundHandle!);
    }
    _activeSoundHandle = null;
    _activeAudioSource = null;
    position.value = Duration.zero;
    duration.value = Duration.zero;
    isPlaying.value = false;
  }

  /// Seeks to a specific position in the audio.
  void seekAudio(double seconds) {
    if (_activeSoundHandle != null) {
      final seekPosition = Duration(seconds: seconds.toInt());
      soLoud.seek(_activeSoundHandle!, seekPosition);
      position.value = seekPosition;
    }
  }

  deleteMessage({required id}){
    Get.back();
  }
  editMessage({required id}){

  }

  /// Handles sending a text message.
  /// Shows a dialog with options to Edit or Delete the message.
  /// Mimics the style of Telegram/WhatsApp context menus.
  /// Shows a popup menu at a specific (x, y) position.
  ///
  /// [tapPosition] is the global coordinate where the user tapped.
  Offset tapPosition = Offset.zero;
  Future<void> showMessageOptions({
    required BuildContext context,
    required Offset tapPosition,
    required VoidCallback onEditPressed,
    required VoidCallback onDeletePressed,
  }) async {
    // Calculate where to show the menu.
    // If the tap is too low, show it above the finger, otherwise below.
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final double screenHeight = overlay.size.height;
    final double screenWidth = overlay.size.width;

    // Adjust X to keep menu on screen
    double left = tapPosition.dx;
    if (left + 150.w > screenWidth) {
      left = screenWidth - 160.w; // Shift left if too close to right edge
    }

    // Adjust Y to keep menu on screen
    double top = tapPosition.dy;
    bool showAbove = false;
    if (top + 120.h > screenHeight) {
      top = top - 120.h; // Show above the tap if too close to bottom
      showAbove = true;
    }

    await showDialog(
      context: context,
      barrierColor: Colors.black12, // Slight dimming
      builder: (context) {
        return Stack(
          children: [
            Positioned(
              left: left,
              top: top,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: 150.w, // Fixed width for the menu
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // --- Edit Option ---
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          onEditPressed();
                        },
                        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          child: Row(
                            children: [
                              Icon(IconsaxPlusLinear.edit_2, color: Colors.black87, size: 20.sp),
                              SizedBox(width: 12.w),
                              Text(
                                "Edit",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Divider(height: 1, thickness: 0.5, color: Colors.grey[200]),

                      // --- Delete Option ---
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          onDeletePressed();
                        },
                        borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          child: Row(
                            children: [
                              Icon(IconsaxPlusLinear.minus_square, color: Colors.redAccent, size: 20.sp),
                              SizedBox(width: 12.w),
                              Text(
                                "Delete",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }



}
