//
//  base64.cpp
//  crossme
//
//  Created by Dmitrii Torkhov <dmitriitorkhov@gmail.com> on 27.08.2025.
//  Copyright © 2025 Dmitrii Torkhov. All rights reserved.
//

#include "base64/base64.hpp"
#include "libbase64.h"

std::string dtor::base64::encode(const std::string &data) {
    char out[(data.length() + 2) / 3 * 4];
    size_t out_len;

    base64_encode(data.c_str(), data.length(), out, &out_len, 0);

    return {out, out_len};
}

std::string dtor::base64::decode(const std::string &data) {
    if (data.empty()) {
        return "";
    }

    char out[data.length() / 4 * 3 + 1];
    size_t out_len;

    base64_decode(data.c_str(), data.length(), out, &out_len, 0);

    return {out, out_len};
}
