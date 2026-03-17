#include "bluetooth.h"
#include "crypto.h"
#include "storage.h"
#include "btservice_gfp_api.h"
#include <fast_pair.h>

const uint8 MODEL_ID_ATS28xx[3] = {0x1E, 0x89, 0xA7};
const uint8 PRIVATE_ANTI_SPOOFING_KEY_ATS28xx[32] = {
    0x0b, 0xfa, 0x93, 0x46, 0xcb, 0x1e, 0x27, 0x5f, 0x78, 0x01, 0x49, 0x36, 0x6c, 0x78, 0xdf, 0x42,
    0xb2, 0xaf, 0x0b, 0x79, 0xe4, 0x30, 0xc7, 0x20, 0x51, 0x9a, 0xc1, 0xfb, 0x6c, 0xba, 0x54, 0x6a};

extern void* fastpair_init(uint8* model_id, uint8 *spoofing_key)
{
    CryptoProvider *crypto;
    StorageProvider *storage;
    BluetoothProvider *bluetooth;
    FastPair* handle = NULL;

    init_bluetooth(&bluetooth);
    init_storage(&storage);
    init_crypto(&crypto);

    if(!model_id || !spoofing_key){
        handle = fast_pair(MODEL_ID_ATS28xx, PRIVATE_ANTI_SPOOFING_KEY_ATS28xx, bluetooth, storage, crypto);
    }
    else{
        handle = fast_pair(model_id,spoofing_key, bluetooth, storage, crypto);    
    }
    return (void *)handle;
}

