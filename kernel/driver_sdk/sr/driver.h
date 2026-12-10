#ifndef SR_DRIVER_H
#define SR_DRIVER_H

#include <cstddef>
#include <cstdint>
#include <sys/types.h>

class Sr_Kernel {
public:
    Sr_Kernel();
    ~Sr_Kernel();

    bool init_driver_rw();
    void cleanup_driver_rw();

    void set_target_pid(pid_t pid);
    pid_t get_target_pid();
    int getPID(char *package_name);

    long get_module_base(const char *module_name);

    bool read_memory(unsigned long address, void *buffer, size_t size);
    bool write_memory(unsigned long address, const void *buffer, size_t size);

    template <typename T>
    T read(uintptr_t address) {
        T value{};
        (void)read_memory(static_cast<unsigned long>(address),
                          &value, sizeof(value));
        return value;
    }

    template <typename T>
    bool write(uintptr_t address, const T &value) {
        return write_memory(static_cast<unsigned long>(address),
                            &value, sizeof(value));
    }

    void touch_set_screen_size(int screen_w, int screen_h);
    bool touch_down_or_move(int slot, int x, int y);
    bool touch_down(int slot, int x, int y);
    bool touch_move(int slot, int x, int y);
    bool touch_up(int slot);

    void Gyro_Update(float x, float y);
    void Gyro_Up();

};

/* Kept as an ABI symbol.  Applications may assign their own instance. */
extern Sr_Kernel *drive;

#endif /* SR_DRIVER_H */
