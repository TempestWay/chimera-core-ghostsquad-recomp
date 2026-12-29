#include "gsq/recomp.h"
#include "ninja.h"
#include "training.h"
#include "io/reaper.h"
#include "settings.h"
namespace gsq {
namespace training {
bool on(){return false;}
bool playing(){return false;}
bool active(){return false;}
bool voices_silenced(){return false;}
bool gun_hidden(int){return false;}
void per_vblank(unsigned long){}
bool guest_hook(Cpu&,uint32_t){return false;}
}
namespace ninja {
std::filesystem::path overlay_dir(){return {};}
bool hud_texture(std::vector<uint8_t>&,std::vector<uint8_t>&){return false;}
bool swat_tono(){return false;}
}
namespace io::reaper { void update(int,bool,int,int,bool,bool){} }
namespace settings {
std::string get(const char* key){
    const char* value=strcmp(key,"show_gun")==0 ? getenv("GSQUAD_SHOW_GUN") : nullptr;
    return value ? value : "";
}
}
}
