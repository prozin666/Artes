-- ======================
-- PIXEL PAINTER PRO (V5.3 - SUPORTE 16x16 + 32x32 DINÂMICO)
-- ======================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Variáveis dinâmicas (agora mudam conforme a arte)
local currentGRID = 32
local currentTOTAL = 1024

-- ⬇⬇⬇ SLOTS (BOT EDITA AQUI) ⬇⬇⬇
local ARTS = {
    {
        name = "Exemplo Base (32x32)",
        playlist = "Todas",
        map = [[
Pixel 1 (0,0) = FF0000 | ...
        ]]
    },
    {
        name = "Shrex",
        playlist = "Memes",
        map = [[
Pixel 1 (0,0) = 15222A | Pixel 2 (1,0) = 15222A | Pixel 3 (2,0) = 15222A | Pixel 4 (3,0) = 15222A | Pixel 5 (4,0) = 16232B | Pixel 6 (5,0) = 15222A | Pixel 7 (6,0) = 16232B | Pixel 8 (7,0) = 16232B | Pixel 9 (8,0) = 15222A | Pixel 10 (9,0) = 15222A | Pixel 11 (10,0) = 172228 | Pixel 12 (11,0) = 17212A | Pixel 13 (12,0) = 172228 | Pixel 14 (13,0) = 172228 | Pixel 15 (14,0) = 17212B | Pixel 16 (15,0) = 17212B | Pixel 17 (16,0) = 17212A | Pixel 18 (17,0) = 18222B | Pixel 19 (18,0) = 16232B | Pixel 20 (19,0) = 16232B | Pixel 21 (20,0) = 15222A | Pixel 22 (21,0) = 15222A | Pixel 23 (22,0) = 15222A | Pixel 24 (23,0) = 15222A | Pixel 25 (24,0) = 16232B | Pixel 26 (25,0) = 15222A | Pixel 27 (26,0) = 0E191F | Pixel 28 (27,0) = 15222A | Pixel 29 (28,0) = 0E191F | Pixel 30 (29,0) = 132028 | Pixel 31 (30,0) = 0E191F | Pixel 32 (31,0) = 15222A
Pixel 33 (0,1) = 15222A | Pixel 34 (1,1) = 15222A | Pixel 35 (2,1) = 15222A | Pixel 36 (3,1) = 16232B | Pixel 37 (4,1) = 16232B | Pixel 38 (5,1) = 15222A | Pixel 39 (6,1) = 15222A | Pixel 40 (7,1) = 16232B | Pixel 41 (8,1) = 15222A | Pixel 42 (9,1) = 192227 | Pixel 43 (10,1) = 7B5747 | Pixel 44 (11,1) = 7B5747 | Pixel 45 (12,1) = 7B5747 | Pixel 46 (13,1) = 7B5844 | Pixel 47 (14,1) = 7B5845 | Pixel 48 (15,1) = 7B5845 | Pixel 49 (16,1) = 7B5845 | Pixel 50 (17,1) = 795A46 | Pixel 51 (18,1) = 16232B | Pixel 52 (19,1) = 16232B | Pixel 53 (20,1) = 16232B | Pixel 54 (21,1) = 15222A | Pixel 55 (22,1) = 15222A | Pixel 56 (23,1) = 15222A | Pixel 57 (24,1) = 15222A | Pixel 58 (25,1) = 15222A | Pixel 59 (26,1) = 0E191F | Pixel 60 (27,1) = 15222A | Pixel 61 (28,1) = 0E191D | Pixel 62 (29,1) = 15222A | Pixel 63 (30,1) = 0E191F | Pixel 64 (31,1) = 15222A
Pixel 65 (0,2) = 15222A | Pixel 66 (1,2) = 15222A | Pixel 67 (2,2) = 15222A | Pixel 68 (3,2) = 15222A | Pixel 69 (4,2) = 15222A | Pixel 70 (5,2) = 16232B | Pixel 71 (6,2) = 16232B | Pixel 72 (7,2) = 16232B | Pixel 73 (8,2) = 192227 | Pixel 74 (9,2) = 7B5749 | Pixel 75 (10,2) = 7B5747 | Pixel 76 (11,2) = 7B5845 | Pixel 77 (12,2) = 795545 | Pixel 78 (13,2) = 4E3227 | Pixel 79 (14,2) = 4D3227 | Pixel 80 (15,2) = 795643 | Pixel 81 (16,2) = 4E3227 | Pixel 82 (17,2) = 4E3227 | Pixel 83 (18,2) = E7EAEF | Pixel 84 (19,2) = E7EAF1 | Pixel 85 (20,2) = 16232B | Pixel 86 (21,2) = 16232B | Pixel 87 (22,2) = 16232B | Pixel 88 (23,2) = 15222A | Pixel 89 (24,2) = 15222A | Pixel 90 (25,2) = 15222A | Pixel 91 (26,2) = 101920 | Pixel 92 (27,2) = 15222A | Pixel 93 (28,2) = 0E191D | Pixel 94 (29,2) = 15222A | Pixel 95 (30,2) = 0E191F | Pixel 96 (31,2) = 15222A
Pixel 97 (0,3) = 15222A | Pixel 98 (1,3) = 15222A | Pixel 99 (2,3) = 15222A | Pixel 100 (3,3) = 15222A | Pixel 101 (4,3) = 15222A | Pixel 102 (5,3) = 16232B | Pixel 103 (6,3) = 18222B | Pixel 104 (7,3) = EAE9F1 | Pixel 105 (8,3) = 7D5A47 | Pixel 106 (9,3) = 7C5745 | Pixel 107 (10,3) = 795643 | Pixel 108 (11,3) = 795643 | Pixel 109 (12,3) = 4E3227 | Pixel 110 (13,3) = 4E3227 | Pixel 111 (14,3) = 4E3227 | Pixel 112 (15,3) = 4D3227 | Pixel 113 (16,3) = 7D5845 | Pixel 114 (17,3) = 4E3227 | Pixel 115 (18,3) = 4E3227 | Pixel 116 (19,3) = B1BAC1 | Pixel 117 (20,3) = EBEBF5 | Pixel 118 (21,3) = 16232B | Pixel 119 (22,3) = 16232B | Pixel 120 (23,3) = 15222A | Pixel 121 (24,3) = 15222A | Pixel 122 (25,3) = 15222A | Pixel 123 (26,3) = 101920 | Pixel 124 (27,3) = 15222A | Pixel 125 (28,3) = 101920 | Pixel 126 (29,3) = 15222A | Pixel 127 (30,3) = 101920 | Pixel 128 (31,3) = 15222A
Pixel 129 (0,4) = 15222A | Pixel 130 (1,4) = 15222A | Pixel 131 (2,4) = 16232B | Pixel 132 (3,4) = 15222A | Pixel 133 (4,4) = 16232B | Pixel 134 (5,4) = 18222B | Pixel 135 (6,4) = E9EAEF | Pixel 136 (7,4) = 7D5A47 | Pixel 137 (8,4) = 7B5845 | Pixel 138 (9,4) = 7B5844 | Pixel 139 (10,4) = 503228 | Pixel 140 (11,4) = 4E3226 | Pixel 141 (12,4) = 4E3226 | Pixel 142 (13,4) = 513124 | Pixel 143 (14,4) = 4D3227 | Pixel 144 (15,4) = 513126 | Pixel 145 (16,4) = 503325 | Pixel 146 (17,4) = 503227 | Pixel 147 (18,4) = 4E3227 | Pixel 148 (19,4) = 4E3227 | Pixel 149 (20,4) = 4E332A | Pixel 150 (21,4) = E9ECF3 | Pixel 151 (22,4) = 16232B | Pixel 152 (23,4) = 16232B | Pixel 153 (24,4) = 15222A | Pixel 154 (25,4) = 15222A | Pixel 155 (26,4) = 101920 | Pixel 156 (27,4) = 15222A | Pixel 157 (28,4) = 101920 | Pixel 158 (29,4) = 15222A | Pixel 159 (30,4) = 101920 | Pixel 160 (31,4) = 15222A
Pixel 161 (0,5) = 171A23 | Pixel 162 (1,5) = 171A23 | Pixel 163 (2,5) = 171A23 | Pixel 164 (3,5) = 171A23 | Pixel 165 (4,5) = 181B24 | Pixel 166 (5,5) = E6E9EE | Pixel 167 (6,5) = B5BABE | Pixel 168 (7,5) = 7B5845 | Pixel 169 (8,5) = 7B5844 | Pixel 170 (9,5) = 4F3127 | Pixel 171 (10,5) = 533125 | Pixel 172 (11,5) = 533125 | Pixel 173 (12,5) = 533125 | Pixel 174 (13,5) = C16945 | Pixel 175 (14,5) = C16745 | Pixel 176 (15,5) = C16745 | Pixel 177 (16,5) = C26949 | Pixel 178 (17,5) = 513328 | Pixel 179 (18,5) = 523227 | Pixel 180 (19,5) = 4E3227 | Pixel 181 (20,5) = 4F3528 | Pixel 182 (21,5) = B1BCC2 | Pixel 183 (22,5) = E6E9F0 | Pixel 184 (23,5) = 16232B | Pixel 185 (24,5) = 16232B | Pixel 186 (25,5) = 15222A | Pixel 187 (26,5) = 101920 | Pixel 188 (27,5) = 15222B | Pixel 189 (28,5) = 101920 | Pixel 190 (29,5) = 15222A | Pixel 191 (30,5) = 101920 | Pixel 192 (31,5) = 15222A
Pixel 193 (0,6) = 171A23 | Pixel 194 (1,6) = 171A23 | Pixel 195 (2,6) = 171A23 | Pixel 196 (3,6) = 171A23 | Pixel 197 (4,6) = 181B24 | Pixel 198 (5,6) = E9ECF3 | Pixel 199 (6,6) = 4F3328 | Pixel 200 (7,6) = 7D5A47 | Pixel 201 (8,6) = 4F3127 | Pixel 202 (9,6) = 523120 | Pixel 203 (10,6) = C26947 | Pixel 204 (11,6) = C26845 | Pixel 205 (12,6) = C36947 | Pixel 206 (13,6) = FFB37F | Pixel 207 (14,6) = FFB37F | Pixel 208 (15,6) = FEB080 | Pixel 209 (16,6) = C56B48 | Pixel 210 (17,6) = 533127 | Pixel 211 (18,6) = C26A46 | Pixel 212 (19,6) = 523225 | Pixel 213 (20,6) = 503227 | Pixel 214 (21,6) = 4E3129 | Pixel 215 (22,6) = E8EBF2 | Pixel 216 (23,6) = E9ECF3 | Pixel 217 (24,6) = 202C3C | Pixel 218 (25,6) = 1D2D3A | Pixel 219 (26,6) = 1D2D3A | Pixel 220 (27,6) = 1D2D3A | Pixel 221 (28,6) = 111A21 | Pixel 222 (29,6) = 16232B | Pixel 223 (30,6) = 101920 | Pixel 224 (31,6) = 15222A
Pixel 225 (0,7) = 171A23 | Pixel 226 (1,7) = 171A23 | Pixel 227 (2,7) = 171A23 | Pixel 228 (3,7) = 171A23 | Pixel 229 (4,7) = E7EAF1 | Pixel 230 (5,7) = B4B8C3 | Pixel 231 (6,7) = 4F3327 | Pixel 232 (7,7) = 4E3227 | Pixel 233 (8,7) = 523225 | Pixel 234 (9,7) = C06844 | Pixel 235 (10,7) = ED8D5D | Pixel 236 (11,7) = FEB17D | Pixel 237 (12,7) = FFB37F | Pixel 238 (13,7) = FFB37F | Pixel 239 (14,7) = FEB07F | Pixel 240 (15,7) = FFB37F | Pixel 241 (16,7) = FFB182 | Pixel 242 (17,7) = EB915D | Pixel 243 (18,7) = EB915F | Pixel 244 (19,7) = C46A47 | Pixel 245 (20,7) = 503227 | Pixel 246 (21,7) = 513329 | Pixel 247 (22,7) = AFB8BF | Pixel 248 (23,7) = E7EAF1 | Pixel 249 (24,7) = E9ECF1 | Pixel 250 (25,7) = 8EACB6 | Pixel 251 (26,7) = 8EACB6 | Pixel 252 (27,7) = 8DABB5 | Pixel 253 (28,7) = 1E2E3B | Pixel 254 (29,7) = 16232B | Pixel 255 (30,7) = 101920 | Pixel 256 (31,7) = 15222A
Pixel 257 (0,8) = 171A23 | Pixel 258 (1,8) = 171A23 | Pixel 259 (2,8) = 171A23 | Pixel 260 (3,8) = 181B24 | Pixel 261 (4,8) = E5E9F2 | Pixel 262 (5,8) = 4F3327 | Pixel 263 (6,8) = 4E3227 | Pixel 264 (7,8) = 4E3227 | Pixel 265 (8,8) = 523024 | Pixel 266 (9,8) = EC8E5B | Pixel 267 (10,8) = FEB17D | Pixel 268 (11,8) = FFB37F | Pixel 269 (12,8) = FFB282 | Pixel 270 (13,8) = FFB281 | Pixel 271 (14,8) = FFB281 | Pixel 272 (15,8) = FEB07F | Pixel 273 (16,8) = FEB17D | Pixel 274 (17,8) = EC905D | Pixel 275 (18,8) = EA8E5D | Pixel 276 (19,8) = E78F5F | Pixel 277 (20,8) = 523225 | Pixel 278 (21,8) = 4F3325 | Pixel 279 (22,8) = B0B9C0 | Pixel 280 (23,8) = AFB8BF | Pixel 281 (24,8) = E6E9F0 | Pixel 282 (25,8) = E5EFF1 | Pixel 283 (26,8) = 8EACB6 | Pixel 284 (27,8) = 1E2E3B | Pixel 285 (28,8) = 1E2E3B | Pixel 286 (29,8) = 16232B | Pixel 287 (30,8) = 101920 | Pixel 288 (31,8) = 15222A
Pixel 289 (0,9) = 171A23 | Pixel 290 (1,9) = 171A23 | Pixel 291 (2,9) = 171A23 | Pixel 292 (3,9) = E9ECF1 | Pixel 293 (4,9) = B0B9C0 | Pixel 294 (5,9) = B1B8C0 | Pixel 295 (6,9) = 4E3227 | Pixel 296 (7,9) = 4F3528 | Pixel 297 (8,9) = C06844 | Pixel 298 (9,9) = EB915D | Pixel 299 (10,9) = FFB37F | Pixel 300 (11,9) = FFB37F | Pixel 301 (12,9) = FFB37F | Pixel 302 (13,9) = FFB37F | Pixel 303 (14,9) = FFB37F | Pixel 304 (15,9) = FFB282 | Pixel 305 (16,9) = FEB07F | Pixel 306 (17,9) = FDB384 | Pixel 307 (18,9) = E9915F | Pixel 308 (19,9) = E78F5D | Pixel 309 (20,9) = E9915F | Pixel 310 (21,9) = 4E3425 | Pixel 311 (22,9) = 5F6871 | Pixel 312 (23,9) = 5F6871 | Pixel 313 (24,9) = B0BBC1 | Pixel 314 (25,9) = E9ECF1 | Pixel 315 (26,9) = E6E9F0 | Pixel 316 (27,9) = 1F2F3C | Pixel 317 (28,9) = 1E2E3B | Pixel 318 (29,9) = 293949 | Pixel 319 (30,9) = 101920 | Pixel 320 (31,9) = 15222A
Pixel 321 (0,10) = 171A23 | Pixel 322 (1,10) = 171A23 | Pixel 323 (2,10) = 171A23 | Pixel 324 (3,10) = E6E9F0 | Pixel 325 (4,10) = B0B9C0 | Pixel 326 (5,10) = 212D39 | Pixel 327 (6,10) = 4B3327 | Pixel 328 (7,10) = 523227 | Pixel 329 (8,10) = E98F5D | Pixel 330 (9,10) = EA8E5B | Pixel 331 (10,10) = FFB381 | Pixel 332 (11,10) = FFB382 | Pixel 333 (12,10) = FFB281 | Pixel 334 (13,10) = FEB17D | Pixel 335 (14,10) = FFB37F | Pixel 336 (15,10) = FFB281 | Pixel 337 (16,10) = FBB182 | Pixel 338 (17,10) = 523024 | Pixel 339 (18,10) = 533125 | Pixel 340 (19,10) = 523120 | Pixel 341 (20,10) = E68E60 | Pixel 342 (21,10) = 523225 | Pixel 343 (22,10) = 5E6871 | Pixel 344 (23,10) = 5F6871 | Pixel 345 (24,10) = E6E9F0 | Pixel 346 (25,10) = E6EBF1 | Pixel 347 (26,10) = E7EAF1 | Pixel 348 (27,10) = 1E2E3B | Pixel 349 (28,10) = 1E2E3D | Pixel 350 (29,10) = 283848 | Pixel 351 (30,10) = 101920 | Pixel 352 (31,10) = 15222A
Pixel 353 (0,11) = 171A23 | Pixel 354 (1,11) = 171A23 | Pixel 355 (2,11) = 181B24 | Pixel 356 (3,11) = E7EAF1 | Pixel 357 (4,11) = B0B9C0 | Pixel 358 (5,11) = 1E2E3B | Pixel 359 (6,11) = 1F2C35 | Pixel 360 (7,11) = 503227 | Pixel 361 (8,11) = E98F5D | Pixel 362 (9,11) = E78F5F | Pixel 363 (10,11) = 533223 | Pixel 364 (11,11) = 4F3423 | Pixel 365 (12,11) = 543022 | Pixel 366 (13,11) = FFB281 | Pixel 367 (14,11) = FEB07F | Pixel 368 (15,11) = EC905F | Pixel 369 (16,11) = C36946 | Pixel 370 (17,11) = C46746 | Pixel 371 (18,11) = C06A49 | Pixel 372 (19,11) = C16846 | Pixel 373 (20,11) = EC925E | Pixel 374 (21,11) = C46A47 | Pixel 375 (22,11) = 4E3226 | Pixel 376 (23,11) = 606972 | Pixel 377 (24,11) = E8EDF1 | Pixel 378 (25,11) = 9AD8E7 | Pixel 379 (26,11) = E9ECF3 | Pixel 380 (27,11) = 1F2F3C | Pixel 381 (28,11) = 1E2E3B | Pixel 382 (29,11) = 283949 | Pixel 383 (30,11) = 0F1A20 | Pixel 384 (31,11) = 15222A
Pixel 385 (0,12) = 171A23 | Pixel 386 (1,12) = 171A23 | Pixel 387 (2,12) = 181B24 | Pixel 388 (3,12) = E8EDF3 | Pixel 389 (4,12) = 1E2E3D | Pixel 390 (5,12) = 1F2F3C | Pixel 391 (6,12) = 606A74 | Pixel 392 (7,12) = 4E3226 | Pixel 393 (8,12) = E69061 | Pixel 394 (9,12) = 542E21 | Pixel 395 (10,12) = EB9061 | Pixel 396 (11,12) = C36B47 | Pixel 397 (12,12) = C36947 | Pixel 398 (13,12) = C56846 | Pixel 399 (14,12) = EA8E5D | Pixel 400 (15,12) = EA9260 | Pixel 401 (16,12) = C26845 | Pixel 402 (17,12) = F2EBE5 | Pixel 403 (18,12) = 301C15 | Pixel 404 (19,12) = F1EAE2 | Pixel 405 (20,12) = C56944 | Pixel 406 (21,12) = EA9260 | Pixel 407 (22,12) = 503227 | Pixel 408 (23,12) = 5F6871 | Pixel 409 (24,12) = E8EDF0 | Pixel 410 (25,12) = 9ED9EB | Pixel 411 (26,12) = E6EDF5 | Pixel 412 (27,12) = 1F2F3E | Pixel 413 (28,12) = 1E2E3B | Pixel 414 (29,12) = 283848 | Pixel 415 (30,12) = 1D2D3A | Pixel 416 (31,12) = 15222B
Pixel 417 (0,13) = 171A23 | Pixel 418 (1,13) = 181A26 | Pixel 419 (2,13) = E9ECF1 | Pixel 420 (3,13) = B0B9C0 | Pixel 421 (4,13) = 1E2E3D | Pixel 422 (5,13) = E7EAF1 | Pixel 423 (6,13) = 5F6972 | Pixel 424 (7,13) = 606A73 | Pixel 425 (8,13) = 533326 | Pixel 426 (9,13) = EA905E | Pixel 427 (10,13) = C66C49 | Pixel 428 (11,13) = 351915 | Pixel 429 (12,13) = F1EDE2 | Pixel 430 (13,13) = C56944 | Pixel 431 (14,13) = EB915F | Pixel 432 (15,13) = FEB080 | Pixel 433 (16,13) = EC9260 | Pixel 434 (17,13) = EC9162 | Pixel 435 (18,13) = E98E5F | Pixel 436 (19,13) = EC9260 | Pixel 437 (20,13) = FFB37F | Pixel 438 (21,13) = FEB07F | Pixel 439 (22,13) = 4F3224 | Pixel 440 (23,13) = 616B6D | Pixel 441 (24,13) = 606972 | Pixel 442 (25,13) = E6EEF1 | Pixel 443 (26,13) = 9BDAE9 | Pixel 444 (27,13) = E6EBF1 | Pixel 445 (28,13) = 1F2F3C | Pixel 446 (29,13) = 293949 | Pixel 447 (30,13) = 1E2E3B | Pixel 448 (31,13) = 15222A
Pixel 449 (0,14) = 171A23 | Pixel 450 (1,14) = 171A23 | Pixel 451 (2,14) = E7EAF1 | Pixel 452 (3,14) = E6E9F0 | Pixel 453 (4,14) = B1BAC1 | Pixel 454 (5,14) = E7EAF1 | Pixel 455 (6,14) = 616A73 | Pixel 456 (7,14) = 5E6872 | Pixel 457 (8,14) = 523225 | Pixel 458 (9,14) = E98F5D | Pixel 459 (10,14) = E98F5D | Pixel 460 (11,14) = EA8F60 | Pixel 461 (12,14) = E98F5D | Pixel 462 (13,14) = ED915E | Pixel 463 (14,14) = ED915E | Pixel 464 (15,14) = FFB37F | Pixel 465 (16,14) = FFB281 | Pixel 466 (17,14) = FFB07D | Pixel 467 (18,14) = FEB17D | Pixel 468 (19,14) = FFB37F | Pixel 469 (20,14) = FFB37F | Pixel 470 (21,14) = FFB37F | Pixel 471 (22,14) = EA9260 | Pixel 472 (23,14) = 4F3224 | Pixel 473 (24,14) = 606972 | Pixel 474 (25,14) = E7ECF2 | Pixel 475 (26,14) = 9BDBE7 | Pixel 476 (27,14) = E7ECF2 | Pixel 477 (28,14) = 1F2F3C | Pixel 478 (29,14) = 293949 | Pixel 479 (30,14) = 1E2E3B | Pixel 480 (31,14) = 15222A
Pixel 481 (0,15) = 161A26 | Pixel 482 (1,15) = 161A26 | Pixel 483 (2,15) = 161A26 | Pixel 484 (3,15) = E6E9F2 | Pixel 485 (4,15) = E9ECF1 | Pixel 486 (5,15) = E8E9EE | Pixel 487 (6,15) = 606972 | Pixel 488 (7,15) = 5F686F | Pixel 489 (8,15) = 513424 | Pixel 490 (9,15) = EB915D | Pixel 491 (10,15) = FFB37F | Pixel 492 (11,15) = FFB281 | Pixel 493 (12,15) = FFB281 | Pixel 494 (13,15) = FFB281 | Pixel 495 (14,15) = EB915D | Pixel 496 (15,15) = FFB37F | Pixel 497 (16,15) = FEB07F | Pixel 498 (17,15) = EC925E | Pixel 499 (18,15) = FEB17D | Pixel 500 (19,15) = FEB17D | Pixel 501 (20,15) = FEB17D | Pixel 502 (21,15) = FFB27F | Pixel 503 (22,15) = EB9361 | Pixel 504 (23,15) = 4F3224 | Pixel 505 (24,15) = 606873 | Pixel 506 (25,15) = E8EBF2 | Pixel 507 (26,15) = E7EAF1 | Pixel 508 (27,15) = B1BAC3 | Pixel 509 (28,15) = 1F2F3C | Pixel 510 (29,15) = 293949 | Pixel 511 (30,15) = 1E2E3B | Pixel 512 (31,15) = 1D2D3A
Pixel 513 (0,16) = 17407E | Pixel 514 (1,16) = 17407E | Pixel 515 (2,16) = 1A4280 | Pixel 516 (3,16) = 122F5B | Pixel 517 (4,16) = E6EDF5 | Pixel 518 (5,16) = A0D9EC | Pixel 519 (6,16) = E6EDF3 | Pixel 520 (7,16) = 606972 | Pixel 521 (8,16) = 616775 | Pixel 522 (9,16) = EA9260 | Pixel 523 (10,16) = FFB37F | Pixel 524 (11,16) = FFB37F | Pixel 525 (12,16) = FFB37F | Pixel 526 (13,16) = FFB37F | Pixel 527 (14,16) = FFB37F | Pixel 528 (15,16) = FFB37F | Pixel 529 (16,16) = FFB282 | Pixel 530 (17,16) = C46843 | Pixel 531 (18,16) = EC905D | Pixel 532 (19,16) = FEB17D | Pixel 533 (20,16) = FDB17D | Pixel 534 (21,16) = EC9260 | Pixel 535 (22,16) = EA9260 | Pixel 536 (23,16) = 503325 | Pixel 537 (24,16) = 606972 | Pixel 538 (25,16) = E9ECF3 | Pixel 539 (26,16) = E7EAF1 | Pixel 540 (27,16) = 161922 | Pixel 541 (28,16) = 171A23 | Pixel 542 (29,16) = 293A4A | Pixel 543 (30,16) = 1D2D3A | Pixel 544 (31,16) = 1D2D3A
Pixel 545 (0,17) = 17407E | Pixel 546 (1,17) = 17407E | Pixel 547 (2,17) = 18407D | Pixel 548 (3,17) = 152D5B | Pixel 549 (4,17) = E9ECF3 | Pixel 550 (5,17) = E6EDF3 | Pixel 551 (6,17) = 9CDAE9 | Pixel 552 (7,17) = 606972 | Pixel 553 (8,17) = 606970 | Pixel 554 (9,17) = 5C4136 | Pixel 555 (10,17) = EC905D | Pixel 556 (11,17) = FEB17D | Pixel 557 (12,17) = FEB17D | Pixel 558 (13,17) = EC905D | Pixel 559 (14,17) = EC905F | Pixel 560 (15,17) = C36742 | Pixel 561 (16,17) = C56944 | Pixel 562 (17,17) = C46843 | Pixel 563 (18,17) = FEB17D | Pixel 564 (19,17) = FEB17D | Pixel 565 (20,17) = EC8E5B | Pixel 566 (21,17) = EC905F | Pixel 567 (22,17) = E9915F | Pixel 568 (23,17) = 503228 | Pixel 569 (24,17) = 606972 | Pixel 570 (25,17) = E7EAF1 | Pixel 571 (26,17) = B3BCC5 | Pixel 572 (27,17) = 181B24 | Pixel 573 (28,17) = 171A23 | Pixel 574 (29,17) = 171A23 | Pixel 575 (30,17) = 1D2D3A | Pixel 576 (31,17) = 1D2D3A
Pixel 577 (0,18) = 122D5C | Pixel 578 (1,18) = 122D5C | Pixel 579 (2,18) = 132E5D | Pixel 580 (3,18) = 122D5C | Pixel 581 (4,18) = 122D5A | Pixel 582 (5,18) = E6EDF3 | Pixel 583 (6,18) = 9CDAE9 | Pixel 584 (7,18) = E7EAF1 | Pixel 585 (8,18) = 606A73 | Pixel 586 (9,18) = 594234 | Pixel 587 (10,18) = EB915D | Pixel 588 (11,18) = EC905D | Pixel 589 (12,18) = EC8E5B | Pixel 590 (13,18) = FEB17D | Pixel 591 (14,18) = FEB17D | Pixel 592 (15,18) = FEB17D | Pixel 593 (16,18) = FFB182 | Pixel 594 (17,18) = FFB282 | Pixel 595 (18,18) = FEB080 | Pixel 596 (19,18) = FEB17D | Pixel 597 (20,18) = EA8E5B | Pixel 598 (21,18) = EA8E5B | Pixel 599 (22,18) = E98F5A | Pixel 600 (23,18) = 4E3224 | Pixel 601 (24,18) = 626B74 | Pixel 602 (25,18) = B1BAC1 | Pixel 603 (26,18) = 171A23 | Pixel 604 (27,18) = 181B24 | Pixel 605 (28,18) = 171A23 | Pixel 606 (29,18) = 171A23 | Pixel 607 (30,18) = 2B3B4B | Pixel 608 (31,18) = 1D2D3A
Pixel 609 (0,19) = 112E5A | Pixel 610 (1,19) = 112D5C | Pixel 611 (2,19) = 122E56 | Pixel 612 (3,19) = 142C5C | Pixel 613 (4,19) = 112D5D | Pixel 614 (5,19) = EDEAF5 | Pixel 615 (6,19) = E9ECF3 | Pixel 616 (7,19) = E6E9F0 | Pixel 617 (8,19) = 606A73 | Pixel 618 (9,19) = 616E74 | Pixel 619 (10,19) = C56646 | Pixel 620 (11,19) = EA8E5B | Pixel 621 (12,19) = EC905F | Pixel 622 (13,19) = EC905F | Pixel 623 (14,19) = FFB281 | Pixel 624 (15,19) = FFB07F | Pixel 625 (16,19) = D15E4C | Pixel 626 (17,19) = D2594E | Pixel 627 (18,19) = F09078 | Pixel 628 (19,19) = C66842 | Pixel 629 (20,19) = EA8E5D | Pixel 630 (21,19) = EA8E5B | Pixel 631 (22,19) = C46A48 | Pixel 632 (23,19) = 371B17 | Pixel 633 (24,19) = 171A23 | Pixel 634 (25,19) = 171A23 | Pixel 635 (26,19) = 171A21 | Pixel 636 (27,19) = 171A23 | Pixel 637 (28,19) = 171A23 | Pixel 638 (29,19) = 171A23 | Pixel 639 (30,19) = 171A23 | Pixel 640 (31,19) = 283848
Pixel 641 (0,20) = 141B2B | Pixel 642 (1,20) = 151B2B | Pixel 643 (2,20) = 1B182B | Pixel 644 (3,20) = 068BD0 | Pixel 645 (4,20) = 078ACE | Pixel 646 (5,20) = 038CD0 | Pixel 647 (6,20) = EBE8F1 | Pixel 648 (7,20) = EAE9F1 | Pixel 649 (8,20) = E9ECF3 | Pixel 650 (9,20) = 606A73 | Pixel 651 (10,20) = 596A71 | Pixel 652 (11,20) = C2653C | Pixel 653 (12,20) = EA8E5B | Pixel 654 (13,20) = EA8E5D | Pixel 655 (14,20) = EC905F | Pixel 656 (15,20) = C66844 | Pixel 657 (16,20) = 69110D | Pixel 658 (17,20) = 6B140B | Pixel 659 (18,20) = D05F4F | Pixel 660 (19,20) = EA8E5D | Pixel 661 (20,20) = E98F5B | Pixel 662 (21,20) = E98E5F | Pixel 663 (22,20) = 391C18 | Pixel 664 (23,20) = 171B27 | Pixel 665 (24,20) = 171A23 | Pixel 666 (25,20) = 181B24 | Pixel 667 (26,20) = 171A21 | Pixel 668 (27,20) = 181B24 | Pixel 669 (28,20) = 171A23 | Pixel 670 (29,20) = 171A23 | Pixel 671 (30,20) = 171A21 | Pixel 672 (31,20) = 171A21
Pixel 673 (0,21) = FFB382 | Pixel 674 (1,21) = FFAF7D | Pixel 675 (2,21) = 088DD2 | Pixel 676 (3,21) = 0989D0 | Pixel 677 (4,21) = 066DB0 | Pixel 678 (5,21) = 066DAF | Pixel 679 (6,21) = 066DB0 | Pixel 680 (7,21) = 036CAE | Pixel 681 (8,21) = ECEDF2 | Pixel 682 (9,21) = 5C6876 | Pixel 683 (10,21) = 054783 | Pixel 684 (11,21) = 004889 | Pixel 685 (12,21) = C86B40 | Pixel 686 (13,21) = E98F5A | Pixel 687 (14,21) = EA8E5B | Pixel 688 (15,21) = EA8E5B | Pixel 689 (16,21) = F18E79 | Pixel 690 (17,21) = F18E79 | Pixel 691 (18,21) = F18D75 | Pixel 692 (19,21) = EA8E5D | Pixel 693 (20,21) = EA8E5D | Pixel 694 (21,21) = C56944 | Pixel 695 (22,21) = C36A42 | Pixel 696 (23,21) = 06457B | Pixel 697 (24,21) = 191925 | Pixel 698 (25,21) = 171926 | Pixel 699 (26,21) = 171A23 | Pixel 700 (27,21) = 171A21 | Pixel 701 (28,21) = 171A21 | Pixel 702 (29,21) = 171A23 | Pixel 703 (30,21) = 171A21 | Pixel 704 (31,21) = 171A21
Pixel 705 (0,22) = FFB27F | Pixel 706 (1,22) = 0790D4 | Pixel 707 (2,22) = 046BAD | Pixel 708 (3,22) = 056AAE | Pixel 709 (4,22) = 056AAE | Pixel 710 (5,22) = 056BAD | Pixel 711 (6,22) = 046BAD | Pixel 712 (7,22) = 014886 | Pixel 713 (8,22) = 036AAC | Pixel 714 (9,22) = 056BAD | Pixel 715 (10,22) = 034786 | Pixel 716 (11,22) = 0368AE | Pixel 717 (12,22) = 01468B | Pixel 718 (13,22) = C56741 | Pixel 719 (14,22) = EA8E5D | Pixel 720 (15,22) = EA8E5D | Pixel 721 (16,22) = C56743 | Pixel 722 (17,22) = C56743 | Pixel 723 (18,22) = C66A45 | Pixel 724 (19,22) = E98F5B | Pixel 725 (20,22) = E98F5B | Pixel 726 (21,22) = C56944 | Pixel 727 (22,22) = C36A42 | Pixel 728 (23,22) = 054582 | Pixel 729 (24,22) = 044481 | Pixel 730 (25,22) = 08437D | Pixel 731 (26,22) = 161A26 | Pixel 732 (27,22) = 161A26 | Pixel 733 (28,22) = 171A23 | Pixel 734 (29,22) = 171A23 | Pixel 735 (30,22) = 171A23 | Pixel 736 (31,22) = 171A23
Pixel 737 (0,23) = FFB27F | Pixel 738 (1,23) = 046BAE | Pixel 739 (2,23) = 076DAF | Pixel 740 (3,23) = 014785 | Pixel 741 (4,23) = 024886 | Pixel 742 (5,23) = 046AAC | Pixel 743 (6,23) = 046BAE | Pixel 744 (7,23) = 024886 | Pixel 745 (8,23) = 046AAC | Pixel 746 (9,23) = 046AAC | Pixel 747 (10,23) = 024886 | Pixel 748 (11,23) = 046AAC | Pixel 749 (12,23) = 014582 | Pixel 750 (13,23) = EB905B | Pixel 751 (14,23) = C56942 | Pixel 752 (15,23) = E88E59 | Pixel 753 (16,23) = E98D5A | Pixel 754 (17,23) = E98D5A | Pixel 755 (18,23) = E98E59 | Pixel 756 (19,23) = E98E59 | Pixel 757 (20,23) = C46843 | Pixel 758 (21,23) = EA8F5A | Pixel 759 (22,23) = CA693C | Pixel 760 (23,23) = 004682 | Pixel 761 (24,23) = 014782 | Pixel 762 (25,23) = 076AAB | Pixel 763 (26,23) = 01467F | Pixel 764 (27,23) = 04457F | Pixel 765 (28,23) = 161A26 | Pixel 766 (29,23) = 1A1826 | Pixel 767 (30,23) = 171A23 | Pixel 768 (31,23) = 171A23
Pixel 769 (0,24) = EE905D | Pixel 770 (1,24) = 024886 | Pixel 771 (2,24) = 014785 | Pixel 772 (3,24) = 014785 | Pixel 773 (4,24) = 014785 | Pixel 774 (5,24) = 0568AB | Pixel 775 (6,24) = 014785 | Pixel 776 (7,24) = 034786 | Pixel 777 (8,24) = 046AAC | Pixel 778 (9,24) = 046AAA | Pixel 779 (10,24) = 014785 | Pixel 780 (11,24) = 0669AA | Pixel 781 (12,24) = 0668A9 | Pixel 782 (13,24) = 024687 | Pixel 783 (14,24) = E98B55 | Pixel 784 (15,24) = C56944 | Pixel 785 (16,24) = C46745 | Pixel 786 (17,24) = C46843 | Pixel 787 (18,24) = C46843 | Pixel 788 (19,24) = C46841 | Pixel 789 (20,24) = F0905E | Pixel 790 (21,24) = CA6B3F | Pixel 791 (22,24) = 014785 | Pixel 792 (23,24) = 014681 | Pixel 793 (24,24) = 024782 | Pixel 794 (25,24) = 024685 | Pixel 795 (26,24) = 0469AD | Pixel 796 (27,24) = 0667AB | Pixel 797 (28,24) = 034581 | Pixel 798 (29,24) = 054781 | Pixel 799 (30,24) = 191826 | Pixel 800 (31,24) = 161A25
Pixel 801 (0,25) = EA8E5D | Pixel 802 (1,25) = 044683 | Pixel 803 (2,25) = 034581 | Pixel 804 (3,25) = 034484 | Pixel 805 (4,25) = 034582 | Pixel 806 (5,25) = 026CAA | Pixel 807 (6,25) = 01467F | Pixel 808 (7,25) = 0469B1 | Pixel 809 (8,25) = 026BAD | Pixel 810 (9,25) = 026AA7 | Pixel 811 (10,25) = 016AAC | Pixel 812 (11,25) = 016AAB | Pixel 813 (12,25) = 016BA9 | Pixel 814 (13,25) = 016AAE | Pixel 815 (14,25) = 024886 | Pixel 816 (15,25) = ED8D5B | Pixel 817 (16,25) = E78F5D | Pixel 818 (17,25) = E98C60 | Pixel 819 (18,25) = EC905D | Pixel 820 (19,25) = EA8F60 | Pixel 821 (20,25) = 044682 | Pixel 822 (21,25) = 034581 | Pixel 823 (22,25) = 054680 | Pixel 824 (23,25) = 03457F | Pixel 825 (24,25) = 01467F | Pixel 826 (25,25) = 03457F | Pixel 827 (26,25) = 044680 | Pixel 828 (27,25) = 03457F | Pixel 829 (28,25) = 0268B0 | Pixel 830 (29,25) = 0168AD | Pixel 831 (30,25) = 024782 | Pixel 832 (31,25) = 06447F
Pixel 833 (0,26) = 020001 | Pixel 834 (1,26) = 010100 | Pixel 835 (2,26) = 000300 | Pixel 836 (3,26) = 000201 | Pixel 837 (4,26) = 000200 | Pixel 838 (5,26) = 010103 | Pixel 839 (6,26) = 010100 | Pixel 840 (7,26) = 010103 | Pixel 841 (8,26) = 010103 | Pixel 842 (9,26) = 000200 | Pixel 843 (10,26) = 010101 | Pixel 844 (11,26) = 000300 | Pixel 845 (12,26) = 000300 | Pixel 846 (13,26) = 000300 | Pixel 847 (14,26) = 000300 | Pixel 848 (15,26) = 020001 | Pixel 849 (16,26) = 000200 | Pixel 850 (17,26) = 000300 | Pixel 851 (18,26) = 000300 | Pixel 852 (19,26) = 000300 | Pixel 853 (20,26) = 000200 | Pixel 854 (21,26) = 020003 | Pixel 855 (22,26) = 000200 | Pixel 856 (23,26) = 000300 | Pixel 857 (24,26) = 000300 | Pixel 858 (25,26) = 000300 | Pixel 859 (26,26) = 020003 | Pixel 860 (27,26) = 010100 | Pixel 861 (28,26) = 010103 | Pixel 862 (29,26) = 010103 | Pixel 863 (30,26) = 000200 | Pixel 864 (31,26) = 020003
Pixel 865 (0,27) = 000200 | Pixel 866 (1,27) = F9181E | Pixel 867 (2,27) = FA1921 | Pixel 868 (3,27) = FB181F | Pixel 869 (4,27) = FD1C24 | Pixel 870 (5,27) = 000200 | Pixel 871 (6,27) = FE1824 | Pixel 872 (7,27) = 000201 | Pixel 873 (8,27) = 000200 | Pixel 874 (9,27) = FE1B26 | Pixel 875 (10,27) = 000300 | Pixel 876 (11,27) = FB1A1E | Pixel 877 (12,27) = FB181F | Pixel 878 (13,27) = FB181F | Pixel 879 (14,27) = FE1B24 | Pixel 880 (15,27) = 000300 | Pixel 881 (16,27) = FB191D | Pixel 882 (17,27) = FA1A1B | Pixel 883 (18,27) = FA181C | Pixel 884 (19,27) = FE1824 | Pixel 885 (20,27) = FC1922 | Pixel 886 (21,27) = 000200 | Pixel 887 (22,27) = FD181F | Pixel 888 (23,27) = FD181D | Pixel 889 (24,27) = F91921 | Pixel 890 (25,27) = FC1924 | Pixel 891 (26,27) = 000200 | Pixel 892 (27,27) = FF1A28 | Pixel 893 (28,27) = 000200 | Pixel 894 (29,27) = 000200 | Pixel 895 (30,27) = FF1724 | Pixel 896 (31,27) = 000201
Pixel 897 (0,28) = 000200 | Pixel 898 (1,28) = FE1822 | Pixel 899 (2,28) = B8292B | Pixel 900 (3,28) = BC2B30 | Pixel 901 (4,28) = 000201 | Pixel 902 (5,28) = 000200 | Pixel 903 (6,28) = FA1921 | Pixel 904 (7,28) = BD282A | Pixel 905 (8,28) = BD2B2C | Pixel 906 (9,28) = FB1823 | Pixel 907 (10,28) = 000200 | Pixel 908 (11,28) = FB1A20 | Pixel 909 (12,28) = BD2729 | Pixel 910 (13,28) = BD262B | Pixel 911 (14,28) = 000200 | Pixel 912 (15,28) = 000200 | Pixel 913 (16,28) = FB191D | Pixel 914 (17,28) = FE1824 | Pixel 915 (18,28) = 000300 | Pixel 916 (19,28) = 000400 | Pixel 917 (20,28) = FF1825 | Pixel 918 (21,28) = 000200 | Pixel 919 (22,28) = FB1A20 | Pixel 920 (23,28) = BD282C | Pixel 921 (24,28) = C22830 | Pixel 922 (25,28) = 000201 | Pixel 923 (26,28) = 010101 | Pixel 924 (27,28) = 000200 | Pixel 925 (28,28) = FB1A20 | Pixel 926 (29,28) = FA1A24 | Pixel 927 (30,28) = 000201 | Pixel 928 (31,28) = 010101
Pixel 929 (0,29) = 010101 | Pixel 930 (1,29) = 000301 | Pixel 931 (2,29) = 000400 | Pixel 932 (3,29) = 000300 | Pixel 933 (4,29) = FE181B | Pixel 934 (5,29) = 000400 | Pixel 935 (6,29) = FC1924 | Pixel 936 (7,29) = 430000 | Pixel 937 (8,29) = 430000 | Pixel 938 (9,29) = FB1823 | Pixel 939 (10,29) = 000300 | Pixel 940 (11,29) = FB1821 | Pixel 941 (12,29) = 490000 | Pixel 942 (13,29) = 490000 | Pixel 943 (14,29) = 000200 | Pixel 944 (15,29) = 000200 | Pixel 945 (16,29) = FA191D | Pixel 946 (17,29) = FB191D | Pixel 947 (18,29) = FD181F | Pixel 948 (19,29) = FB1924 | Pixel 949 (20,29) = 000301 | Pixel 950 (21,29) = 000200 | Pixel 951 (22,29) = FA181A | Pixel 952 (23,29) = 4A0000 | Pixel 953 (24,29) = 4B0000 | Pixel 954 (25,29) = 000300 | Pixel 955 (26,29) = 010101 | Pixel 956 (27,29) = 000200 | Pixel 957 (28,29) = F81B20 | Pixel 958 (29,29) = FA171E | Pixel 959 (30,29) = 000200 | Pixel 960 (31,29) = 010101
Pixel 961 (0,30) = 000200 | Pixel 962 (1,30) = FC1920 | Pixel 963 (2,30) = FD181F | Pixel 964 (3,30) = F81B20 | Pixel 965 (4,30) = FB181F | Pixel 966 (5,30) = 000400 | Pixel 967 (6,30) = FF1724 | Pixel 968 (7,30) = 000201 | Pixel 969 (8,30) = 000300 | Pixel 970 (9,30) = FA1623 | Pixel 971 (10,30) = 000200 | Pixel 972 (11,30) = FD161E | Pixel 973 (12,30) = FA191F | Pixel 974 (13,30) = F71A1F | Pixel 975 (14,30) = FD1721 | Pixel 976 (15,30) = 000200 | Pixel 977 (16,30) = FC1A1C | Pixel 978 (17,30) = FF1724 | Pixel 979 (18,30) = 000400 | Pixel 980 (19,30) = FB1A22 | Pixel 981 (20,30) = FC1924 | Pixel 982 (21,30) = 000200 | Pixel 983 (22,30) = FB1A20 | Pixel 984 (23,30) = FB181F | Pixel 985 (24,30) = F9181E | Pixel 986 (25,30) = FF1822 | Pixel 987 (26,30) = 000300 | Pixel 988 (27,30) = FE1624 | Pixel 989 (28,30) = 000200 | Pixel 990 (29,30) = 000200 | Pixel 991 (30,30) = FD1A25 | Pixel 992 (31,30) = 000201
Pixel 993 (0,31) = 010101 | Pixel 994 (1,31) = 000201 | Pixel 995 (2,31) = 000201 | Pixel 996 (3,31) = 000201 | Pixel 997 (4,31) = 010101 | Pixel 998 (5,31) = 010101 | Pixel 999 (6,31) = 000201 | Pixel 1000 (7,31) = 010101 | Pixel 1001 (8,31) = 010101 | Pixel 1002 (9,31) = 000201 | Pixel 1003 (10,31) = 010101 | Pixel 1004 (11,31) = 000201 | Pixel 1005 (12,31) = 000201 | Pixel 1006 (13,31) = 000201 | Pixel 1007 (14,31) = 000201 | Pixel 1008 (15,31) = 010101 | Pixel 1009 (16,31) = 000201 | Pixel 1010 (17,31) = 010101 | Pixel 1011 (18,31) = 010101 | Pixel 1012 (19,31) = 000201 | Pixel 1013 (20,31) = 010101 | Pixel 1014 (21,31) = 010101 | Pixel 1015 (22,31) = 000201 | Pixel 1016 (23,31) = 000201 | Pixel 1017 (24,31) = 000201 | Pixel 1018 (25,31) = 010101 | Pixel 1019 (26,31) = 010101 | Pixel 1020 (27,31) = 000201 | Pixel 1021 (28,31) = 010101 | Pixel 1022 (29,31) = 010101 | Pixel 1023 (30,31) = 000201 | Pixel 1024 (31,31) = 010101
        ]]
    },
    {
        name = "Elgato",
        playlist = "Memes",
        map = [[
Pixel 1 (0,0) = 1B2830 | Pixel 2 (1,0) = 1C2931 | Pixel 3 (2,0) = 1A272F | Pixel 4 (3,0) = 18252D | Pixel 5 (4,0) = 18252D | Pixel 6 (5,0) = 19262E | Pixel 7 (6,0) = 19262E | Pixel 8 (7,0) = 1A252B | Pixel 9 (8,0) = 1A252B | Pixel 10 (9,0) = 19242A | Pixel 11 (10,0) = 1D262B | Pixel 12 (11,0) = 293335 | Pixel 13 (12,0) = 494E54 | Pixel 14 (13,0) = 313439 | Pixel 15 (14,0) = 2F3035 | Pixel 16 (15,0) = 303136 | Pixel 17 (16,0) = 22292F | Pixel 18 (17,0) = 1D242A | Pixel 19 (18,0) = 192428 | Pixel 20 (19,0) = 182327 | Pixel 21 (20,0) = 162125 | Pixel 22 (21,0) = 162127 | Pixel 23 (22,0) = 162127 | Pixel 24 (23,0) = 162125 | Pixel 25 (24,0) = 172226 | Pixel 26 (25,0) = 182327 | Pixel 27 (26,0) = 111C20 | Pixel 28 (27,0) = 172224 | Pixel 29 (28,0) = 101B1D | Pixel 30 (29,0) = 161D25 | Pixel 31 (30,0) = 171C22 | Pixel 32 (31,0) = 151C22
Pixel 33 (0,1) = 1B262C | Pixel 34 (1,1) = 1E292F | Pixel 35 (2,1) = 1C272D | Pixel 36 (3,1) = 19242A | Pixel 37 (4,1) = 1B262C | Pixel 38 (5,1) = 1C272D | Pixel 39 (6,1) = 1C272D | Pixel 40 (7,1) = 172629 | Pixel 41 (8,1) = 1D212A | Pixel 42 (9,1) = 292E31 | Pixel 43 (10,1) = 5A5E61 | Pixel 44 (11,1) = 7B8083 | Pixel 45 (12,1) = 686C6D | Pixel 46 (13,1) = 5C5E5D | Pixel 47 (14,1) = 5D5E59 | Pixel 48 (15,1) = 63645F | Pixel 49 (16,1) = 666865 | Pixel 50 (17,1) = 444A4A | Pixel 51 (18,1) = 2A2F32 | Pixel 52 (19,1) = 1A2328 | Pixel 53 (20,1) = 182327 | Pixel 54 (21,1) = 162125 | Pixel 55 (22,1) = 162125 | Pixel 56 (23,1) = 172224 | Pixel 57 (24,1) = 172224 | Pixel 58 (25,1) = 172224 | Pixel 59 (26,1) = 101B1D | Pixel 60 (27,1) = 172224 | Pixel 61 (28,1) = 111B1D | Pixel 62 (29,1) = 162123 | Pixel 63 (30,1) = 111C1E | Pixel 64 (31,1) = 151A1E
Pixel 65 (0,2) = 19242A | Pixel 66 (1,2) = 1D282E | Pixel 67 (2,2) = 1C272D | Pixel 68 (3,2) = 19242A | Pixel 69 (4,2) = 1A252B | Pixel 70 (5,2) = 1A252B | Pixel 71 (6,2) = 1A252B | Pixel 72 (7,2) = 1D2528 | Pixel 73 (8,2) = 323635 | Pixel 74 (9,2) = 7E7B76 | Pixel 75 (10,2) = 82817C | Pixel 76 (11,2) = 6F706A | Pixel 77 (12,2) = 5D6059 | Pixel 78 (13,2) = 45443F | Pixel 79 (14,2) = 4C4845 | Pixel 80 (15,2) = 454140 | Pixel 81 (16,2) = 3E3D3B | Pixel 82 (17,2) = 525453 | Pixel 83 (18,2) = 8D9597 | Pixel 84 (19,2) = 525D5F | Pixel 85 (20,2) = 1F2A2E | Pixel 86 (21,2) = 172226 | Pixel 87 (22,2) = 172226 | Pixel 88 (23,2) = 172224 | Pixel 89 (24,2) = 141F21 | Pixel 90 (25,2) = 172224 | Pixel 91 (26,2) = 101B1D | Pixel 92 (27,2) = 182224 | Pixel 93 (28,2) = 101A1C | Pixel 94 (29,2) = 172123 | Pixel 95 (30,2) = 131B1E | Pixel 96 (31,2) = 151A1E
Pixel 97 (0,3) = 19242A | Pixel 98 (1,3) = 1D282E | Pixel 99 (2,3) = 1D282E | Pixel 100 (3,3) = 19242A | Pixel 101 (4,3) = 1A252B | Pixel 102 (5,3) = 1B262C | Pixel 103 (6,3) = 19242A | Pixel 104 (7,3) = 4F5457 | Pixel 105 (8,3) = 878883 | Pixel 106 (9,3) = 79746E | Pixel 107 (10,3) = 5B574E | Pixel 108 (11,3) = 57534A | Pixel 109 (12,3) = 45423B | Pixel 110 (13,3) = 4C4441 | Pixel 111 (14,3) = 544943 | Pixel 112 (15,3) = 524743 | Pixel 113 (16,3) = 594F4D | Pixel 114 (17,3) = 302E2F | Pixel 115 (18,3) = 5B6161 | Pixel 116 (19,3) = 7D848A | Pixel 117 (20,3) = 555E65 | Pixel 118 (21,3) = 162127 | Pixel 119 (22,3) = 162125 | Pixel 120 (23,3) = 172224 | Pixel 121 (24,3) = 141F21 | Pixel 122 (25,3) = 172224 | Pixel 123 (26,3) = 111C1E | Pixel 124 (27,3) = 172224 | Pixel 125 (28,3) = 0D181A | Pixel 126 (29,3) = 1B2026 | Pixel 127 (30,3) = 131A20 | Pixel 128 (31,3) = 171C20
Pixel 129 (0,4) = 1A252B | Pixel 130 (1,4) = 1C272D | Pixel 131 (2,4) = 19242A | Pixel 132 (3,4) = 19242A | Pixel 133 (4,4) = 182327 | Pixel 134 (5,4) = 1B2429 | Pixel 135 (6,4) = 595D5E | Pixel 136 (7,4) = 787974 | Pixel 137 (8,4) = 69695F | Pixel 138 (9,4) = 5D564E | Pixel 139 (10,4) = 4B4841 | Pixel 140 (11,4) = 463F39 | Pixel 141 (12,4) = 3C312B | Pixel 142 (13,4) = 5B4A40 | Pixel 143 (14,4) = 71594F | Pixel 144 (15,4) = 664941 | Pixel 145 (16,4) = 634841 | Pixel 146 (17,4) = 493A37 | Pixel 147 (18,4) = 45403D | Pixel 148 (19,4) = 4A4A4A | Pixel 149 (20,4) = 464749 | Pixel 150 (21,4) = A3ACB3 | Pixel 151 (22,4) = 1B262C | Pixel 152 (23,4) = 162125 | Pixel 153 (24,4) = 152026 | Pixel 154 (25,4) = 172228 | Pixel 155 (26,4) = 101B1F | Pixel 156 (27,4) = 1B2026 | Pixel 157 (28,4) = 11161A | Pixel 158 (29,4) = 1D2025 | Pixel 159 (30,4) = 131A20 | Pixel 160 (31,4) = 14191D
Pixel 161 (0,5) = 141B23 | Pixel 162 (1,5) = 161D25 | Pixel 163 (2,5) = 161F26 | Pixel 164 (3,5) = 152026 | Pixel 165 (4,5) = 121D21 | Pixel 166 (5,5) = 4E595B | Pixel 167 (6,5) = 70756F | Pixel 168 (7,5) = 6D6864 | Pixel 169 (8,5) = 675E55 | Pixel 170 (9,5) = 5A4D45 | Pixel 171 (10,5) = 5F5148 | Pixel 172 (11,5) = 654E48 | Pixel 173 (12,5) = 664A3F | Pixel 174 (13,5) = 825E4E | Pixel 175 (14,5) = AF826D | Pixel 176 (15,5) = A97760 | Pixel 177 (16,5) = 82543D | Pixel 178 (17,5) = 643E33 | Pixel 179 (18,5) = 4A322E | Pixel 180 (19,5) = 594640 | Pixel 181 (20,5) = 514745 | Pixel 182 (21,5) = 8D8F8E | Pixel 183 (22,5) = 778286 | Pixel 184 (23,5) = 172228 | Pixel 185 (24,5) = 161F26 | Pixel 186 (25,5) = 18202B | Pixel 187 (26,5) = 121A25 | Pixel 188 (27,5) = 181F27 | Pixel 189 (28,5) = 13181E | Pixel 190 (29,5) = 1B1F28 | Pixel 191 (30,5) = 151922 | Pixel 192 (31,5) = 151A1E
Pixel 193 (0,6) = 171C22 | Pixel 194 (1,6) = 171B24 | Pixel 195 (2,6) = 151922 | Pixel 196 (3,6) = 141D24 | Pixel 197 (4,6) = 222B30 | Pixel 198 (5,6) = A8B0B3 | Pixel 199 (6,6) = 666561 | Pixel 200 (7,6) = 6F655B | Pixel 201 (8,6) = 53453A | Pixel 202 (9,6) = 5A3F34 | Pixel 203 (10,6) = 785744 | Pixel 204 (11,6) = 91644F | Pixel 205 (12,6) = A8755A | Pixel 206 (13,6) = D39F78 | Pixel 207 (14,6) = E0A681 | Pixel 208 (15,6) = CE9673 | Pixel 209 (16,6) = B8825E | Pixel 210 (17,6) = 8E5F41 | Pixel 211 (18,6) = 754C36 | Pixel 212 (19,6) = 6C483A | Pixel 213 (20,6) = 5C453F | Pixel 214 (21,6) = 46413D | Pixel 215 (22,6) = BDC5C7 | Pixel 216 (23,6) = 566167 | Pixel 217 (24,6) = 202E39 | Pixel 218 (25,6) = 1E303A | Pixel 219 (26,6) = 1D2F3B | Pixel 220 (27,6) = 0F1F2C | Pixel 221 (28,6) = 0F1925 | Pixel 222 (29,6) = 1B1F28 | Pixel 223 (30,6) = 151922 | Pixel 224 (31,6) = 171C22
Pixel 225 (0,7) = 161920 | Pixel 226 (1,7) = 161A23 | Pixel 227 (2,7) = 161A23 | Pixel 228 (3,7) = 161D25 | Pixel 229 (4,7) = AFB4BA | Pixel 230 (5,7) = 706F74 | Pixel 231 (6,7) = 655C5D | Pixel 232 (7,7) = 68584B | Pixel 233 (8,7) = 614A3C | Pixel 234 (9,7) = 875A45 | Pixel 235 (10,7) = CB9676 | Pixel 236 (11,7) = D59974 | Pixel 237 (12,7) = E1A17B | Pixel 238 (13,7) = EFB188 | Pixel 239 (14,7) = ECAE85 | Pixel 240 (15,7) = E6A881 | Pixel 241 (16,7) = D19771 | Pixel 242 (17,7) = B9815E | Pixel 243 (18,7) = BA8768 | Pixel 244 (19,7) = 8F5C47 | Pixel 245 (20,7) = 563629 | Pixel 246 (21,7) = 392C23 | Pixel 247 (22,7) = 989A97 | Pixel 248 (23,7) = C6D0D1 | Pixel 249 (24,7) = 879699 | Pixel 250 (25,7) = 698086 | Pixel 251 (26,7) = 4F6D77 | Pixel 252 (27,7) = 4D6975 | Pixel 253 (28,7) = 293C4A | Pixel 254 (29,7) = 19212C | Pixel 255 (30,7) = 131A22 | Pixel 256 (31,7) = 181D23
Pixel 257 (0,8) = 16191E | Pixel 258 (1,8) = 171B24 | Pixel 259 (2,8) = 191E24 | Pixel 260 (3,8) = 20252B | Pixel 261 (4,8) = A2A5AC | Pixel 262 (5,8) = 3A393E | Pixel 263 (6,8) = 564D4E | Pixel 264 (7,8) = 634D3F | Pixel 265 (8,8) = 72533F | Pixel 266 (9,8) = A97357 | Pixel 267 (10,8) = E3A880 | Pixel 268 (11,8) = F7B487 | Pixel 269 (12,8) = FBB88E | Pixel 270 (13,8) = FCBB93 | Pixel 271 (14,8) = F5B78E | Pixel 272 (15,8) = F7B68E | Pixel 273 (16,8) = EAAB80 | Pixel 274 (17,8) = D7A079 | Pixel 275 (18,8) = C7916B | Pixel 276 (19,8) = BE896A | Pixel 277 (20,8) = 6F4C38 | Pixel 278 (21,8) = 382C20 | Pixel 279 (22,8) = 7B7D7C | Pixel 280 (23,8) = A9AEB1 | Pixel 281 (24,8) = C7D0CD | Pixel 282 (25,8) = ADBDBD | Pixel 283 (26,8) = 99B4BB | Pixel 284 (27,8) = 839FAB | Pixel 285 (28,8) = 20343F | Pixel 286 (29,8) = 1F2933 | Pixel 287 (30,8) = 0E1821 | Pixel 288 (31,8) = 191E24
Pixel 289 (0,9) = 16191E | Pixel 290 (1,9) = 171A23 | Pixel 291 (2,9) = 191E24 | Pixel 292 (3,9) = 52555C | Pixel 293 (4,9) = 6D6E73 | Pixel 294 (5,9) = 3A3539 | Pixel 295 (6,9) = 574D4C | Pixel 296 (7,9) = 684D44 | Pixel 297 (8,9) = 8B6349 | Pixel 298 (9,9) = C58B66 | Pixel 299 (10,9) = F1B088 | Pixel 300 (11,9) = FBBB8D | Pixel 301 (12,9) = FDBC92 | Pixel 302 (13,9) = FEBD95 | Pixel 303 (14,9) = FDBC94 | Pixel 304 (15,9) = FDB891 | Pixel 305 (16,9) = EBAB85 | Pixel 306 (17,9) = D69E7B | Pixel 307 (18,9) = BC8F6E | Pixel 308 (19,9) = B8896D | Pixel 309 (20,9) = 956C58 | Pixel 310 (21,9) = 48362A | Pixel 311 (22,9) = 5D5958 | Pixel 312 (23,9) = 62656A | Pixel 313 (24,9) = C4C9CF | Pixel 314 (25,9) = CCD6E0 | Pixel 315 (26,9) = A7BBC4 | Pixel 316 (27,9) = 536976 | Pixel 317 (28,9) = 1C2F3D | Pixel 318 (29,9) = 242D3C | Pixel 319 (30,9) = 101A23 | Pixel 320 (31,9) = 181D23
Pixel 321 (0,10) = 161B1F | Pixel 322 (1,10) = 14191F | Pixel 323 (2,10) = 1A1E27 | Pixel 324 (3,10) = 8D9298 | Pixel 325 (4,10) = 4E4D52 | Pixel 326 (5,10) = 38393D | Pixel 327 (6,10) = 3E3C3D | Pixel 328 (7,10) = 6F5E56 | Pixel 329 (8,10) = B28D70 | Pixel 330 (9,10) = D99B74 | Pixel 331 (10,10) = ECAB83 | Pixel 332 (11,10) = FBBA92 | Pixel 333 (12,10) = FCBE97 | Pixel 334 (13,10) = FDBB98 | Pixel 335 (14,10) = FBBB95 | Pixel 336 (15,10) = FEBA97 | Pixel 337 (16,10) = F2B69A | Pixel 338 (17,10) = DBA992 | Pixel 339 (18,10) = C7A38D | Pixel 340 (19,10) = B2917E | Pixel 341 (20,10) = A3806A | Pixel 342 (21,10) = 584131 | Pixel 343 (22,10) = 534A4F | Pixel 344 (23,10) = 6B7278 | Pixel 345 (24,10) = BDCDDC | Pixel 346 (25,10) = BACEE9 | Pixel 347 (26,10) = B4CEE7 | Pixel 348 (27,10) = 2D4358 | Pixel 349 (28,10) = 1C2F3D | Pixel 350 (29,10) = 2B3946 | Pixel 351 (30,10) = 1B232E | Pixel 352 (31,10) = 181F27
Pixel 353 (0,11) = 14171C | Pixel 354 (1,11) = 14191D | Pixel 355 (2,11) = 1A1E27 | Pixel 356 (3,11) = B4B9BF | Pixel 357 (4,11) = 42454A | Pixel 358 (5,11) = 232D2F | Pixel 359 (6,11) = 353D40 | Pixel 360 (7,11) = 4E4945 | Pixel 361 (8,11) = AE8E77 | Pixel 362 (9,11) = D99E76 | Pixel 363 (10,11) = E3A886 | Pixel 364 (11,11) = F1BFA4 | Pixel 365 (12,11) = F2BEA6 | Pixel 366 (13,11) = FABF9F | Pixel 367 (14,11) = FDBE9D | Pixel 368 (15,11) = F0B190 | Pixel 369 (16,11) = CA9782 | Pixel 370 (17,11) = 875B4E | Pixel 371 (18,11) = 6B4D43 | Pixel 372 (19,11) = 765A4F | Pixel 373 (20,11) = 825C4F | Pixel 374 (21,11) = 886853 | Pixel 375 (22,11) = 51423D | Pixel 376 (23,11) = 646E6F | Pixel 377 (24,11) = AEC1D0 | Pixel 378 (25,11) = AFD6F3 | Pixel 379 (26,11) = A8CEFD | Pixel 380 (27,11) = 314A69 | Pixel 381 (28,11) = 203143 | Pixel 382 (29,11) = 2B3747 | Pixel 383 (30,11) = 1D2635 | Pixel 384 (31,11) = 181F29
Pixel 385 (0,12) = 15181D | Pixel 386 (1,12) = 12171A | Pixel 387 (2,12) = 1C202B | Pixel 388 (3,12) = D4D8E3 | Pixel 389 (4,12) = 28323B | Pixel 390 (5,12) = 2B3840 | Pixel 391 (6,12) = 3E474E | Pixel 392 (7,12) = 3E3E3E | Pixel 393 (8,12) = 947D6B | Pixel 394 (9,12) = C99B7A | Pixel 395 (10,12) = BD8E72 | Pixel 396 (11,12) = 936D58 | Pixel 397 (12,12) = A37A68 | Pixel 398 (13,12) = D7A185 | Pixel 399 (14,12) = EAAB8C | Pixel 400 (15,12) = DB9C7B | Pixel 401 (16,12) = A06C54 | Pixel 402 (17,12) = 7E543E | Pixel 403 (18,12) = 704D3A | Pixel 404 (19,12) = 785A50 | Pixel 405 (20,12) = 916A5B | Pixel 406 (21,12) = AB8369 | Pixel 407 (22,12) = 523A2E | Pixel 408 (23,12) = 5B6064 | Pixel 409 (24,12) = 8C9EAA | Pixel 410 (25,12) = A1CDE8 | Pixel 411 (26,12) = A1D0FC | Pixel 412 (27,12) = 4F658A | Pixel 413 (28,12) = 253545 | Pixel 414 (29,12) = 253544 | Pixel 415 (30,12) = 1E2A38 | Pixel 416 (31,12) = 191F2B
Pixel 417 (0,13) = 171A1F | Pixel 418 (1,13) = 161A1D | Pixel 419 (2,13) = 797B87 | Pixel 420 (3,13) = A2ABB4 | Pixel 421 (4,13) = 27343D | Pixel 422 (5,13) = 47515B | Pixel 423 (6,13) = 7D868D | Pixel 424 (7,13) = 4A4E4D | Pixel 425 (8,13) = 85796D | Pixel 426 (9,13) = A27B5C | Pixel 427 (10,13) = AB7956 | Pixel 428 (11,13) = 9E765D | Pixel 429 (12,13) = 805C4E | Pixel 430 (13,13) = 91634C | Pixel 431 (14,13) = D59879 | Pixel 432 (15,13) = DEA27E | Pixel 433 (16,13) = A56D52 | Pixel 434 (17,13) = 95634C | Pixel 435 (18,13) = 9E6F5B | Pixel 436 (19,13) = AA7D6A | Pixel 437 (20,13) = B0806A | Pixel 438 (21,13) = C09271 | Pixel 439 (22,13) = 745745 | Pixel 440 (23,13) = 57555A | Pixel 441 (24,13) = 71818E | Pixel 442 (25,13) = A6D0E9 | Pixel 443 (26,13) = 9AD0F4 | Pixel 444 (27,13) = 809EC4 | Pixel 445 (28,13) = 223242 | Pixel 446 (29,13) = 263645 | Pixel 447 (30,13) = 1C2939 | Pixel 448 (31,13) = 18202B
Pixel 449 (0,14) = 161920 | Pixel 450 (1,14) = 171B26 | Pixel 451 (2,14) = A4ABB5 | Pixel 452 (3,14) = 69737C | Pixel 453 (4,14) = 54656F | Pixel 454 (5,14) = BBC4CB | Pixel 455 (6,14) = 7C8584 | Pixel 456 (7,14) = 6B6D68 | Pixel 457 (8,14) = 665D58 | Pixel 458 (9,14) = A57B62 | Pixel 459 (10,14) = 93623A | Pixel 460 (11,14) = 7D5138 | Pixel 461 (12,14) = 8D6959 | Pixel 462 (13,14) = A36F5A | Pixel 463 (14,14) = DA997B | Pixel 464 (15,14) = FAB896 | Pixel 465 (16,14) = D59C7F | Pixel 466 (17,14) = C0886F | Pixel 467 (18,14) = B68066 | Pixel 468 (19,14) = C88F74 | Pixel 469 (20,14) = D09D82 | Pixel 470 (21,14) = CB9D7B | Pixel 471 (22,14) = B08E75 | Pixel 472 (23,14) = 524C50 | Pixel 473 (24,14) = 61727C | Pixel 474 (25,14) = B1D1E8 | Pixel 475 (26,14) = 9BCFF4 | Pixel 476 (27,14) = 9EB9E4 | Pixel 477 (28,14) = 263346 | Pixel 478 (29,14) = 273746 | Pixel 479 (30,14) = 202A36 | Pixel 480 (31,14) = 16202A
Pixel 481 (0,15) = 121B24 | Pixel 482 (1,15) = 151B29 | Pixel 483 (2,15) = 424D63 | Pixel 484 (3,15) = AEBAC6 | Pixel 485 (4,15) = CFD7E2 | Pixel 486 (5,15) = CCD4DF | Pixel 487 (6,15) = 70757B | Pixel 488 (7,15) = 6F6B6A | Pixel 489 (8,15) = 48403E | Pixel 490 (9,15) = BA917B | Pixel 491 (10,15) = BF8758 | Pixel 492 (11,15) = BC7D5A | Pixel 493 (12,15) = B77656 | Pixel 494 (13,15) = DA9671 | Pixel 495 (14,15) = EFA57E | Pixel 496 (15,15) = FFB495 | Pixel 497 (16,15) = E7A68A | Pixel 498 (17,15) = D49B7E | Pixel 499 (18,15) = DFA286 | Pixel 500 (19,15) = E6A786 | Pixel 501 (20,15) = DDA282 | Pixel 502 (21,15) = CE9B7E | Pixel 503 (22,15) = BB9379 | Pixel 504 (23,15) = 584946 | Pixel 505 (24,15) = 5B636E | Pixel 506 (25,15) = C3DAE2 | Pixel 507 (26,15) = A6D0E8 | Pixel 508 (27,15) = A5C5EE | Pixel 509 (28,15) = 202D3E | Pixel 510 (29,15) = 29333C | Pixel 511 (30,15) = 232B38 | Pixel 512 (31,15) = 19232C
Pixel 513 (0,16) = 0F2648 | Pixel 514 (1,16) = 112A49 | Pixel 515 (2,16) = 1A3057 | Pixel 516 (3,16) = B7C6E3 | Pixel 517 (4,16) = C9D5E1 | Pixel 518 (5,16) = C2D7EC | Pixel 519 (6,16) = 668E9A | Pixel 520 (7,16) = 606873 | Pixel 521 (8,16) = 4F4E4A | Pixel 522 (9,16) = BC9983 | Pixel 523 (10,16) = D7A175 | Pixel 524 (11,16) = EBA87D | Pixel 525 (12,16) = FAB490 | Pixel 526 (13,16) = FBB089 | Pixel 527 (14,16) = EFA47D | Pixel 528 (15,16) = FEB394 | Pixel 529 (16,16) = EFAD93 | Pixel 530 (17,16) = CB9275 | Pixel 531 (18,16) = CC9577 | Pixel 532 (19,16) = E2A787 | Pixel 533 (20,16) = D19978 | Pixel 534 (21,16) = C99273 | Pixel 535 (22,16) = BD8F77 | Pixel 536 (23,16) = 5F4B42 | Pixel 537 (24,16) = 57575F | Pixel 538 (25,16) = B8CCD5 | Pixel 539 (26,16) = A9CFE4 | Pixel 540 (27,16) = 748CAE | Pixel 541 (28,16) = 1E2631 | Pixel 542 (29,16) = 2B343B | Pixel 543 (30,16) = 242D3C | Pixel 544 (31,16) = 1A2835
Pixel 545 (0,17) = 183765 | Pixel 546 (1,17) = 234471 | Pixel 547 (2,17) = 203866 | Pixel 548 (3,17) = 4E6084 | Pixel 549 (4,17) = C5D0E2 | Pixel 550 (5,17) = B2C9DB | Pixel 551 (6,17) = 95CED9 | Pixel 552 (7,17) = 4F6D77 | Pixel 553 (8,17) = 545857 | Pixel 554 (9,17) = AB988A | Pixel 555 (10,17) = DDB087 | Pixel 556 (11,17) = F3B083 | Pixel 557 (12,17) = FCB48C | Pixel 558 (13,17) = F4A981 | Pixel 559 (14,17) = EDA37E | Pixel 560 (15,17) = FFB696 | Pixel 561 (16,17) = F6B69B | Pixel 562 (17,17) = CF977E | Pixel 563 (18,17) = C38F77 | Pixel 564 (19,17) = C88F74 | Pixel 565 (20,17) = CF9474 | Pixel 566 (21,17) = BF8967 | Pixel 567 (22,17) = B3876A | Pixel 568 (23,17) = 624B3B | Pixel 569 (24,17) = 505050 | Pixel 570 (25,17) = AAB4C0 | Pixel 571 (26,17) = B3CBE7 | Pixel 572 (27,17) = 20304A | Pixel 573 (28,17) = 151E27 | Pixel 574 (29,17) = 262A33 | Pixel 575 (30,17) = 2E3746 | Pixel 576 (31,17) = 1E2F39
Pixel 577 (0,18) = 1A3560 | Pixel 578 (1,18) = 213E68 | Pixel 579 (2,18) = 132E59 | Pixel 580 (3,18) = 1F3159 | Pixel 581 (4,18) = C0CAE5 | Pixel 582 (5,18) = BDCFE3 | Pixel 583 (6,18) = A2D1E3 | Pixel 584 (7,18) = 5F8590 | Pixel 585 (8,18) = 4C5856 | Pixel 586 (9,18) = 796F65 | Pixel 587 (10,18) = D0A98A | Pixel 588 (11,18) = E7A87C | Pixel 589 (12,18) = EAA679 | Pixel 590 (13,18) = E39B73 | Pixel 591 (14,18) = D8946F | Pixel 592 (15,18) = AC6A4A | Pixel 593 (16,18) = BC7F63 | Pixel 594 (17,18) = BD8470 | Pixel 595 (18,18) = C6937E | Pixel 596 (19,18) = C99683 | Pixel 597 (20,18) = C39075 | Pixel 598 (21,18) = B88663 | Pixel 599 (22,18) = AF8366 | Pixel 600 (23,18) = 674C3B | Pixel 601 (24,18) = 4A4945 | Pixel 602 (25,18) = 90959B | Pixel 603 (26,18) = A1B1C1 | Pixel 604 (27,18) = 161F26 | Pixel 605 (28,18) = 1A1A24 | Pixel 606 (29,18) = 252A2E | Pixel 607 (30,18) = 353D4A | Pixel 608 (31,18) = 243441
Pixel 609 (0,19) = 152848 | Pixel 610 (1,19) = 122A46 | Pixel 611 (2,19) = 162A4D | Pixel 612 (3,19) = 1A2E51 | Pixel 613 (4,19) = 536788 | Pixel 614 (5,19) = C2CCE7 | Pixel 615 (6,19) = C0D5EA | Pixel 616 (7,19) = 96BCBD | Pixel 617 (8,19) = 4B5B51 | Pixel 618 (9,19) = 5E5448 | Pixel 619 (10,19) = BD9B82 | Pixel 620 (11,19) = CF9973 | Pixel 621 (12,19) = D29368 | Pixel 622 (13,19) = D79970 | Pixel 623 (14,19) = E7A984 | Pixel 624 (15,19) = E1A283 | Pixel 625 (16,19) = D3977F | Pixel 626 (17,19) = D29B87 | Pixel 627 (18,19) = C89884 | Pixel 628 (19,19) = BF907E | Pixel 629 (20,19) = BA8C72 | Pixel 630 (21,19) = B58668 | Pixel 631 (22,19) = AA806A | Pixel 632 (23,19) = 4B342C | Pixel 633 (24,19) = 37383A | Pixel 634 (25,19) = 3B4044 | Pixel 635 (26,19) = 191E22 | Pixel 636 (27,19) = 131B1D | Pixel 637 (28,19) = 1C1F24 | Pixel 638 (29,19) = 1E2126 | Pixel 639 (30,19) = 2E3740 | Pixel 640 (31,19) = 2B353E
Pixel 641 (0,20) = 121E34 | Pixel 642 (1,20) = 162238 | Pixel 643 (2,20) = 182142 | Pixel 644 (3,20) = 15305B | Pixel 645 (4,20) = 0D3863 | Pixel 646 (5,20) = 6292C0 | Pixel 647 (6,20) = BED4E9 | Pixel 648 (7,20) = C4DEDD | Pixel 649 (8,20) = 536863 | Pixel 650 (9,20) = 4E4A41 | Pixel 651 (10,20) = A2907C | Pixel 652 (11,20) = C09471 | Pixel 653 (12,20) = D09366 | Pixel 654 (13,20) = D4976A | Pixel 655 (14,20) = D39971 | Pixel 656 (15,20) = DDA280 | Pixel 657 (16,20) = DFA58D | Pixel 658 (17,20) = DAA190 | Pixel 659 (18,20) = BE8677 | Pixel 660 (19,20) = B98472 | Pixel 661 (20,20) = B08069 | Pixel 662 (21,20) = B08366 | Pixel 663 (22,20) = 94715E | Pixel 664 (23,20) = 231512 | Pixel 665 (24,20) = 141A1A | Pixel 666 (25,20) = 1D2226 | Pixel 667 (26,20) = 22252A | Pixel 668 (27,20) = 151B1B | Pixel 669 (28,20) = 1B1E23 | Pixel 670 (29,20) = 1D2225 | Pixel 671 (30,20) = 1F242A | Pixel 672 (31,20) = 202528
Pixel 673 (0,21) = 201718 | Pixel 674 (1,21) = 1C242F | Pixel 675 (2,21) = 31658A | Pixel 676 (3,21) = 367CB7 | Pixel 677 (4,21) = 388CCC | Pixel 678 (5,21) = 3D8CC7 | Pixel 679 (6,21) = 9ECEFE | Pixel 680 (7,21) = B4D8E8 | Pixel 681 (8,21) = 9CAFB6 | Pixel 682 (9,21) = 4F4B48 | Pixel 683 (10,21) = 50463D | Pixel 684 (11,21) = B19685 | Pixel 685 (12,21) = C3916C | Pixel 686 (13,21) = CC8F62 | Pixel 687 (14,21) = CF956F | Pixel 688 (15,21) = C68C67 | Pixel 689 (16,21) = 844830 | Pixel 690 (17,21) = 56180B | Pixel 691 (18,21) = 723729 | Pixel 692 (19,21) = A0685B | Pixel 693 (20,21) = AD7A67 | Pixel 694 (21,21) = 9E745C | Pixel 695 (22,21) = 6B503F | Pixel 696 (23,21) = 201A1A | Pixel 697 (24,21) = 161D25 | Pixel 698 (25,21) = 23262B | Pixel 699 (26,21) = 23282C | Pixel 700 (27,21) = 151A1E | Pixel 701 (28,21) = 181D21 | Pixel 702 (29,21) = 1A1F22 | Pixel 703 (30,21) = 1B2024 | Pixel 704 (31,21) = 1C2125
Pixel 705 (0,22) = DDBEA9 | Pixel 706 (1,22) = 5D8AA7 | Pixel 707 (2,22) = 2D83C0 | Pixel 708 (3,22) = 2F80BF | Pixel 709 (4,22) = 3375B2 | Pixel 710 (5,22) = 2D6DAB | Pixel 711 (6,22) = 3270A9 | Pixel 712 (7,22) = 84AAD1 | Pixel 713 (8,22) = C1D6EB | Pixel 714 (9,22) = 424D5F | Pixel 715 (10,22) = 243A52 | Pixel 716 (11,22) = 57708F | Pixel 717 (12,22) = 9C95A5 | Pixel 718 (13,22) = C08D6E | Pixel 719 (14,22) = C38961 | Pixel 720 (15,22) = B47A54 | Pixel 721 (16,22) = D9977D | Pixel 722 (17,22) = 7A3526 | Pixel 723 (18,22) = CB8375 | Pixel 724 (19,22) = AE665A | Pixel 725 (20,22) = B37866 | Pixel 726 (21,22) = 986D5A | Pixel 727 (22,22) = 755644 | Pixel 728 (23,22) = 49464D | Pixel 729 (24,22) = 0F2139 | Pixel 730 (25,22) = 0D1A2A | Pixel 731 (26,22) = 151A20 | Pixel 732 (27,22) = 181B20 | Pixel 733 (28,22) = 16191E | Pixel 734 (29,22) = 181D21 | Pixel 735 (30,22) = 1A1F23 | Pixel 736 (31,22) = 1A1F23
Pixel 737 (0,23) = 8D8E93 | Pixel 738 (1,23) = 337EB5 | Pixel 739 (2,23) = 286EAA | Pixel 740 (3,23) = 1F5A94 | Pixel 741 (4,23) = 305F97 | Pixel 742 (5,23) = 295A94 | Pixel 743 (6,23) = 296098 | Pixel 744 (7,23) = 093467 | Pixel 745 (8,23) = 3D628E | Pixel 746 (9,23) = 3E6C9D | Pixel 747 (10,23) = 083971 | Pixel 748 (11,23) = 35679C | Pixel 749 (12,23) = 48739E | Pixel 750 (13,23) = 97857B | Pixel 751 (14,23) = BC8461 | Pixel 752 (15,23) = B97E5C | Pixel 753 (16,23) = B97858 | Pixel 754 (17,23) = C77F66 | Pixel 755 (18,23) = BD755F | Pixel 756 (19,23) = A76950 | Pixel 757 (20,23) = AB7761 | Pixel 758 (21,23) = 8B6550 | Pixel 759 (22,23) = 806047 | Pixel 760 (23,23) = 3E4152 | Pixel 761 (24,23) = 1F446E | Pixel 762 (25,23) = 002248 | Pixel 763 (26,23) = 0C1E36 | Pixel 764 (27,23) = 111B27 | Pixel 765 (28,23) = 181B20 | Pixel 766 (29,23) = 191C23 | Pixel 767 (30,23) = 161E21 | Pixel 768 (31,23) = 171F22
Pixel 769 (0,24) = 537090 | Pixel 770 (1,24) = 296096 | Pixel 771 (2,24) = 1A487A | Pixel 772 (3,24) = 19436D | Pixel 773 (4,24) = 163C69 | Pixel 774 (5,24) = 254F7F | Pixel 775 (6,24) = 1E4E7F | Pixel 776 (7,24) = 0A3562 | Pixel 777 (8,24) = 305A8A | Pixel 778 (9,24) = 3367A3 | Pixel 779 (10,24) = 0C437C | Pixel 780 (11,24) = 34699F | Pixel 781 (12,24) = 356A9E | Pixel 782 (13,24) = 7D8085 | Pixel 783 (14,24) = AD7B5A | Pixel 784 (15,24) = B07E5B | Pixel 785 (16,24) = BB815C | Pixel 786 (17,24) = B0714E | Pixel 787 (18,24) = AC7356 | Pixel 788 (19,24) = B17F64 | Pixel 789 (20,24) = A6785E | Pixel 790 (21,24) = 8E6851 | Pixel 791 (22,24) = 695650 | Pixel 792 (23,24) = 1E3054 | Pixel 793 (24,24) = 1C4875 | Pixel 794 (25,24) = 2C6092 | Pixel 795 (26,24) = 204E7F | Pixel 796 (27,24) = 01203F | Pixel 797 (28,24) = 0B1F37 | Pixel 798 (29,24) = 111D2B | Pixel 799 (30,24) = 131B1E | Pixel 800 (31,24) = 182224
Pixel 801 (0,25) = 364967 | Pixel 802 (1,25) = 163C6B | Pixel 803 (2,25) = 183D69 | Pixel 804 (3,25) = 14355E | Pixel 805 (4,25) = 153661 | Pixel 806 (5,25) = 214673 | Pixel 807 (6,25) = 184677 | Pixel 808 (7,25) = 103967 | Pixel 809 (8,25) = 376394 | Pixel 810 (9,25) = 2A66A4 | Pixel 811 (10,25) = 15528B | Pixel 812 (11,25) = 285F98 | Pixel 813 (12,25) = 295B90 | Pixel 814 (13,25) = 798B9F | Pixel 815 (14,25) = 9C7963 | Pixel 816 (15,25) = A07354 | Pixel 817 (16,25) = BA8A66 | Pixel 818 (17,25) = C48F6D | Pixel 819 (18,25) = C38E6F | Pixel 820 (19,25) = C69880 | Pixel 821 (20,25) = A77E6A | Pixel 822 (21,25) = 79615D | Pixel 823 (22,25) = 272E48 | Pixel 824 (23,25) = 0D345F | Pixel 825 (24,25) = 113A66 | Pixel 826 (25,25) = 1D4B7C | Pixel 827 (26,25) = 2C5C8C | Pixel 828 (27,25) = 2E5D8B | Pixel 829 (28,25) = 245484 | Pixel 830 (29,25) = 032C58 | Pixel 831 (30,25) = 011B3C | Pixel 832 (31,25) = 112B3A
Pixel 833 (0,26) = 343233 | Pixel 834 (1,26) = 193052 | Pixel 835 (2,26) = 123056 | Pixel 836 (3,26) = 122F57 | Pixel 837 (4,26) = 172D54 | Pixel 838 (5,26) = 244A71 | Pixel 839 (6,26) = 124272 | Pixel 840 (7,26) = 1D4777 | Pixel 841 (8,26) = 2E6294 | Pixel 842 (9,26) = 25639E | Pixel 843 (10,26) = 205893 | Pixel 844 (11,26) = 23588C | Pixel 845 (12,26) = 23568D | Pixel 846 (13,26) = 285481 | Pixel 847 (14,26) = 677081 | Pixel 848 (15,26) = 847B76 | Pixel 849 (16,26) = A07D6A | Pixel 850 (17,26) = B68F7E | Pixel 851 (18,26) = B7907F | Pixel 852 (19,26) = 9F8179 | Pixel 853 (20,26) = 483E47 | Pixel 854 (21,26) = 142745 | Pixel 855 (22,26) = 13335C | Pixel 856 (23,26) = 11396C | Pixel 857 (24,26) = 11366A | Pixel 858 (25,26) = 0E3669 | Pixel 859 (26,26) = 123C6E | Pixel 860 (27,26) = 113C73 | Pixel 861 (28,26) = 255993 | Pixel 862 (29,26) = 245C97 | Pixel 863 (30,26) = 285F98 | Pixel 864 (31,26) = 1C5080
Pixel 865 (0,27) = 634C3E | Pixel 866 (1,27) = 292C33 | Pixel 867 (2,27) = 182C4F | Pixel 868 (3,27) = 132C4B | Pixel 869 (4,27) = 1E324D | Pixel 870 (5,27) = 163C6D | Pixel 871 (6,27) = 16457B | Pixel 872 (7,27) = 265684 | Pixel 873 (8,27) = 2B628B | Pixel 874 (9,27) = 266294 | Pixel 875 (10,27) = 2C5E93 | Pixel 876 (11,27) = 1F5184 | Pixel 877 (12,27) = 23588C | Pixel 878 (13,27) = 16487D | Pixel 879 (14,27) = 0F3566 | Pixel 880 (15,27) = 14315D | Pixel 881 (16,27) = 1C365B | Pixel 882 (17,27) = 29395B | Pixel 883 (18,27) = 263258 | Pixel 884 (19,27) = 1D2B4E | Pixel 885 (20,27) = 19315D | Pixel 886 (21,27) = 133864 | Pixel 887 (22,27) = 12376B | Pixel 888 (23,27) = 10386B | Pixel 889 (24,27) = 123A6E | Pixel 890 (25,27) = 0D366C | Pixel 891 (26,27) = 0F396B | Pixel 892 (27,27) = 23508B | Pixel 893 (28,27) = 235592 | Pixel 894 (29,27) = 255D98 | Pixel 895 (30,27) = 245F99 | Pixel 896 (31,27) = 245C95
Pixel 897 (0,28) = 3D302A | Pixel 898 (1,28) = 292A2E | Pixel 899 (2,28) = 2B3A75 | Pixel 900 (3,28) = 13244F | Pixel 901 (4,28) = 424F60 | Pixel 902 (5,28) = 326094 | Pixel 903 (6,28) = 306E9F | Pixel 904 (7,28) = 73AFD1 | Pixel 905 (8,28) = 6FAACA | Pixel 906 (9,28) = 245A80 | Pixel 907 (10,28) = 22517B | Pixel 908 (11,28) = 2B5788 | Pixel 909 (12,28) = 215086 | Pixel 910 (13,28) = 235087 | Pixel 911 (14,28) = 133B76 | Pixel 912 (15,28) = 11366B | Pixel 913 (16,28) = 153A67 | Pixel 914 (17,28) = 153A67 | Pixel 915 (18,28) = 153D70 | Pixel 916 (19,28) = 173E75 | Pixel 917 (20,28) = 173A72 | Pixel 918 (21,28) = 183F76 | Pixel 919 (22,28) = 153C73 | Pixel 920 (23,28) = 164178 | Pixel 921 (24,28) = 113E75 | Pixel 922 (25,28) = 0C3974 | Pixel 923 (26,28) = 103D78 | Pixel 924 (27,28) = 1B4985 | Pixel 925 (28,28) = 174984 | Pixel 926 (29,28) = 245892 | Pixel 927 (30,28) = 225690 | Pixel 928 (31,28) = 0B3C77
Pixel 929 (0,29) = 2B2B2D | Pixel 930 (1,29) = 29303A | Pixel 931 (2,29) = 2A3256 | Pixel 932 (3,29) = 121933 | Pixel 933 (4,29) = 363E4B | Pixel 934 (5,29) = 3E6292 | Pixel 935 (6,29) = 70AFDA | Pixel 936 (7,29) = 5A9BB9 | Pixel 937 (8,29) = 6FABC3 | Pixel 938 (9,29) = 3C748B | Pixel 939 (10,29) = 356480 | Pixel 940 (11,29) = 1F456A | Pixel 941 (12,29) = 1B4472 | Pixel 942 (13,29) = 1B4279 | Pixel 943 (14,29) = 123A75 | Pixel 944 (15,29) = 173E79 | Pixel 945 (16,29) = 1D447D | Pixel 946 (17,29) = 1E457C | Pixel 947 (18,29) = 183F76 | Pixel 948 (19,29) = 123970 | Pixel 949 (20,29) = 18407B | Pixel 950 (21,29) = 1A437B | Pixel 951 (22,29) = 154077 | Pixel 952 (23,29) = 123F78 | Pixel 953 (24,29) = 12407B | Pixel 954 (25,29) = 0E3C77 | Pixel 955 (26,29) = 14427E | Pixel 956 (27,29) = 15437F | Pixel 957 (28,29) = 0D3F7A | Pixel 958 (29,29) = 11437E | Pixel 959 (30,29) = 11427D | Pixel 960 (31,29) = 11427D
Pixel 961 (0,30) = 15181F | Pixel 962 (1,30) = 191A1F | Pixel 963 (2,30) = 18191B | Pixel 964 (3,30) = 15191C | Pixel 965 (4,30) = 192636 | Pixel 966 (5,30) = 46698F | Pixel 967 (6,30) = 7DAFD0 | Pixel 968 (7,30) = 62A0B9 | Pixel 969 (8,30) = 6DA7BF | Pixel 970 (9,30) = 6DA1B9 | Pixel 971 (10,30) = 6A98B2 | Pixel 972 (11,30) = 214366 | Pixel 973 (12,30) = 183E65 | Pixel 974 (13,30) = 1E4473 | Pixel 975 (14,30) = 1A4476 | Pixel 976 (15,30) = 154377 | Pixel 977 (16,30) = 194276 | Pixel 978 (17,30) = 163E71 | Pixel 979 (18,30) = 194077 | Pixel 980 (19,30) = 18427E | Pixel 981 (20,30) = 15427D | Pixel 982 (21,30) = 14417C | Pixel 983 (22,30) = 14417A | Pixel 984 (23,30) = 16457D | Pixel 985 (24,30) = 10417B | Pixel 986 (25,30) = 11427C | Pixel 987 (26,30) = 164782 | Pixel 988 (27,30) = 144580 | Pixel 989 (28,30) = 144580 | Pixel 990 (29,30) = 144580 | Pixel 991 (30,30) = 0F3D79 | Pixel 992 (31,30) = 13447F
Pixel 993 (0,31) = 13161D | Pixel 994 (1,31) = 18171C | Pixel 995 (2,31) = 16151A | Pixel 996 (3,31) = 13161B | Pixel 997 (4,31) = 47607E | Pixel 998 (5,31) = 386491 | Pixel 999 (6,31) = 678FB2 | Pixel 1000 (7,31) = 6C96AE | Pixel 1001 (8,31) = 7BA8BF | Pixel 1002 (9,31) = 6291AB | Pixel 1003 (10,31) = 315C7C | Pixel 1004 (11,31) = 638EAE | Pixel 1005 (12,31) = 3E6B8A | Pixel 1006 (13,31) = 284D6A | Pixel 1007 (14,31) = 5A85A5 | Pixel 1008 (15,31) = 2F6388 | Pixel 1009 (16,31) = 0D3E67 | Pixel 1010 (17,31) = 234C78 | Pixel 1011 (18,31) = 1B4470 | Pixel 1012 (19,31) = 184378 | Pixel 1013 (20,31) = 13407B | Pixel 1014 (21,31) = 14417C | Pixel 1015 (22,31) = 15437E | Pixel 1016 (23,31) = 16447F | Pixel 1017 (24,31) = 0E3F79 | Pixel 1018 (25,31) = 174883 | Pixel 1019 (26,31) = 174984 | Pixel 1020 (27,31) = 164883 | Pixel 1021 (28,31) = 174984 | Pixel 1022 (29,31) = 184A85 | Pixel 1023 (30,31) = 0A3B76 | Pixel 1024 (31,31) = 154782
        ]]
    }
}
-- ⬆⬆⬆ FIM DOS SLOTS ⬆⬆⬆

local PLAYLISTS = {"Todas", "Aleatórias", "NSFW", "Memes", "Players"}

local selectedMap = nil
local selectedArtName = ""
local selectedArtSize = "32x32"
local isPainting = false
local currentPlaylist = "Todas"

local remote = game.ReplicatedStorage:FindFirstChild("UpdateBoard") or game.Workspace:FindFirstChild("UpdateBoard", true)

-- ======================
-- DETECÇÃO AUTOMÁTICA DE TAMANHO
-- ======================
local function getArtSize(mapText)
    local maxPixel = 0
    for idx in mapText:gmatch("Pixel%s+(%d+)") do
        local n = tonumber(idx)
        if n and n > maxPixel then maxPixel = n end
    end
    if maxPixel <= 256 then
        return 16
    else
        return 32
    end
end

-- ======================
-- UTILITÁRIOS DINÂMICOS
-- ======================
local function logicalToBoardIndex(pixel)
    local zero = pixel - 1
    local y = math.floor(zero / currentGRID)
    local x = zero % currentGRID
    local boardIdx = y * currentGRID + ((currentGRID - 1) - x) + 1
    return boardIdx
end

local function getMyBoard()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name == "1" and obj:IsA("BasePart") and obj.Parent:FindFirstChild(tostring(currentTOTAL)) then
            return obj.Parent
        end
    end
    return nil
end

local function parseTextToArt(text)
    local art = {}
    for idx, hex in text:gmatch("Pixel%s+(%d+)[^=]*=%s*([A-Fa-f0-9]+)") do
        local n = tonumber(idx)
        if n and n >= 1 and n <= currentTOTAL then 
            art[n] = hex:upper() 
        end
    end
    return art
end

local function hexToColor3(hex)
    local r = tonumber(hex:sub(1,2),16) or 255
    local g = tonumber(hex:sub(3,4),16) or 255
    local b = tonumber(hex:sub(5,6),16) or 255
    return Color3.fromRGB(r, g, b)
end

-- ======================
-- VERIFICAÇÃO DE STATUS
-- ======================
local function checkArtStatus(board, artData, setProgress)
    if not board or not artData then 
        setProgress("Aguardando...")
        return 
    end

    local needUpdate = 0
    for i, desiredHex in pairs(artData) do
        local boardIdx = logicalToBoardIndex(i)
        local pixelPart = board:FindFirstChild(tostring(boardIdx))
        if pixelPart and pixelPart:IsA("BasePart") then
            local targetColor = hexToColor3(desiredHex)
            local diff = (pixelPart.Color.R - targetColor.R)^2 + 
                         (pixelPart.Color.G - targetColor.G)^2 + 
                         (pixelPart.Color.B - targetColor.B)^2
            if diff > 0.001 then
                needUpdate = needUpdate + 1
            end
        end
    end

    if needUpdate == 0 then
        setProgress("Arte Feita ✅")
    else
        setProgress("Pronto para pintar!")
    end
end

-- ======================
-- LOOP DE PINTURA (DINÂMICO)
-- ======================
local function startSmartPaint(updateBar, setProgress)
    if isPainting or not selectedMap or not remote then 
        setProgress("❌ SEM ARTE SELECIONADA")
        task.wait(1.5)
        checkArtStatus(getMyBoard(), parseTextToArt(selectedMap), setProgress)
        return 
    end
    
    isPainting = true
    local board = getMyBoard()
    local artData = parseTextToArt(selectedMap)
    
    local needUpdate = {}
    setProgress("🔍 Escaneando quadro...")

    if board then
        for i, desiredHex in pairs(artData) do
            local boardIdx = logicalToBoardIndex(i)
            local pixelPart = board:FindFirstChild(tostring(boardIdx))
            if pixelPart and pixelPart:IsA("BasePart") then
                local targetColor = hexToColor3(desiredHex)
                local diff = (pixelPart.Color.R - targetColor.R)^2 + 
                             (pixelPart.Color.G - targetColor.G)^2 + 
                             (pixelPart.Color.B - targetColor.B)^2
                if diff > 0.001 then
                    table.insert(needUpdate, {id = tostring(boardIdx), color = desiredHex})
                end
            end
        end
    else
        setProgress("❌ QUADRO NÃO ENCONTRADO")
        task.wait(2)
        checkArtStatus(board, artData, setProgress)
        isPainting = false
        return
    end

    local totalToPaint = #needUpdate
    if totalToPaint == 0 then
        setProgress("Arte Feita ✅")
        updateBar(1)
        task.wait(1.5)
        isPainting = false
        return
    end

    local packet = {}
    local painted = 0

    for i, data in ipairs(needUpdate) do
        packet[data.id] = data.color
        painted = i
        local percent = painted / totalToPaint
        updateBar(percent)
        setProgress("Arte Carregando... " .. math.floor(percent * 100) .. "%")

        if #packet >= 128 or i == totalToPaint then
            pcall(function() remote:InvokeServer(packet) end)
            packet = {}
            task.wait(0.02)
        end
    end

    setProgress("Arte Feita ✅")
    updateBar(1)
    task.wait(1.5)
    isPainting = false
end

-- ======================
-- INTERFACE (AGORA DINÂMICA)
-- ======================
local function createGUI()
    if playerGui:FindFirstChild("PixelPainterHUD") then 
        playerGui.PixelPainterHUD:Destroy() 
    end

    local gui = Instance.new("ScreenGui", playerGui)
    gui.Name = "PixelPainterHUD"
    gui.ResetOnSpawn = false

    local toggle = Instance.new("TextButton", gui)
    toggle.Size = UDim2.new(0, 40, 0, 40)
    toggle.Position = UDim2.new(1, -50, 0, 20)
    toggle.Text = "🎨"
    toggle.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    toggle.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", toggle)

    local main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, 280, 0, 325)
    main.AnchorPoint = Vector2.new(1, 0.5)
    main.Position = UDim2.new(1, -10, 0.5, 0)
    main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    main.BackgroundTransparency = 0.15
    main.Visible = false
    main.Active = true
    main.Draggable = true
    Instance.new("UICorner", main)

    toggle.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

    -- Playlists (CORRIGIDO PARA ROLAGEM HORIZONTAL)
    local plFrame = Instance.new("ScrollingFrame", main)
    plFrame.Size = UDim2.new(1, -20, 0, 30)
    plFrame.Position = UDim2.new(0, 10, 0, 10)
    plFrame.BackgroundTransparency = 1
    plFrame.ScrollBarThickness = 0
    plFrame.CanvasSize = UDim2.new(0, 0, 0, 0) -- Reseta o tamanho base
    plFrame.AutomaticCanvasSize = Enum.AutomaticSize.X -- Cresce automaticamente na horizontal
    plFrame.ScrollingDirection = Enum.ScrollingDirection.X -- Força a rolagem horizontal
    
    local plLayout = Instance.new("UIListLayout", plFrame)
    plLayout.FillDirection = Enum.FillDirection.Horizontal
    plLayout.Padding = UDim.new(0, 5)
    plLayout.SortOrder = Enum.SortOrder.LayoutOrder

    -- Scroll de artes (CORRIGIDO PARA ROLAGEM VERTICAL INFINITA)
    local artScroll = Instance.new("ScrollingFrame", main)
    artScroll.Size = UDim2.new(0, 120, 0, 200)
    artScroll.Position = UDim2.new(0, 10, 0, 50)
    artScroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    artScroll.BackgroundTransparency = 0.3
    artScroll.ScrollBarThickness = 2
    artScroll.CanvasSize = UDim2.new(0, 0, 0, 0) -- Reseta o tamanho base
    artScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y -- Cresce automaticamente na vertical
    artScroll.ScrollingDirection = Enum.ScrollingDirection.Y -- Força a rolagem vertical
    
    Instance.new("UIListLayout", artScroll).Padding = UDim.new(0, 2)

    -- Preview (será recriado dinamicamente)
    local previewFrame = Instance.new("Frame", main)
    previewFrame.Size = UDim2.new(0, 130, 0, 130)
    previewFrame.Position = UDim2.new(0, 140, 0, 50)
    previewFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    previewFrame.BackgroundTransparency = 0.2

    local previewGrid = Instance.new("UIGridLayout", previewFrame)
    previewGrid.CellPadding = UDim2.new(0, 0, 0, 0)

    local pixels = {}

    -- Barra e botão
    local progBg = Instance.new("Frame", main)
    progBg.Size = UDim2.new(0, 130, 0, 15)
    progBg.Position = UDim2.new(0, 140, 0, 190)
    progBg.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Instance.new("UICorner", progBg)

    local progBar = Instance.new("Frame", progBg)
    progBar.Size = UDim2.new(0, 0, 1, 0)
    progBar.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
    Instance.new("UICorner", progBar)

    local progTxt = Instance.new("TextLabel", progBg)
    progTxt.Size = UDim2.new(1, 0, 1, 0)
    progTxt.BackgroundTransparency = 1
    progTxt.Text = "Aguardando..."
    progTxt.TextColor3 = Color3.new(1,1,1)
    progTxt.TextSize = 11
    progTxt.Font = Enum.Font.GothamSemibold

    local startBtn = Instance.new("TextButton", main)
    startBtn.Size = UDim2.new(0, 130, 0, 35)
    startBtn.Position = UDim2.new(0, 140, 0, 215)
    startBtn.Text = "INICIAR ARTE"
    startBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    startBtn.TextColor3 = Color3.new(1,1,1)
    startBtn.TextSize = 13
    Instance.new("UICorner", startBtn)

    -- Info
    local infoFrame = Instance.new("Frame", main)
    infoFrame.Size = UDim2.new(0, 130, 0, 75)
    infoFrame.Position = UDim2.new(0, 140, 0, 255)
    infoFrame.BackgroundTransparency = 1

    local infoLabel = Instance.new("TextLabel", infoFrame)
    infoLabel.Size = UDim2.new(1, 0, 1, 0)
    infoLabel.BackgroundTransparency = 1
    infoLabel.TextColor3 = Color3.new(0.9, 0.9, 0.9)
    infoLabel.TextSize = 12.5
    infoLabel.Font = Enum.Font.GothamMedium
    infoLabel.TextXAlignment = Enum.TextXAlignment.Left
    infoLabel.TextYAlignment = Enum.TextYAlignment.Top
    infoLabel.TextWrapped = true

    local function updateBar(percent)
        progBar.Size = UDim2.new(math.clamp(percent, 0, 1), 0, 1, 0)
    end

    local function setProgress(txt)
        progTxt.Text = txt
    end

    local function updateInfo()
        local dataHoje = os.date("%d/%m/%Y")
        infoLabel.Text = "Nome: " .. selectedArtName .. "\nAdicionada em: " .. dataHoje .. "\nTamanho: " .. selectedArtSize
    end

    local function createPreview(size)
        -- Limpa preview anterior
        for _, child in ipairs(previewFrame:GetChildren()) do
            if child:IsA("Frame") then child:Destroy() end
        end
        pixels = {}

        previewGrid.CellSize = size == 16 and UDim2.new(0, 8, 0, 8) or UDim2.new(0, 4, 0, 4)

        local total = size * size
        for i = 1, total do
            local p = Instance.new("Frame", previewFrame)
            p.BorderSizePixel = 0
            p.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            pixels[i] = p
        end
    end

    local function updatePreview(mapText)
        local art = {}
        local total = currentTOTAL
        for i = 1, total do art[i] = "FFFFFF" end

        for idx, hex in mapText:gmatch("Pixel%s+(%d+)[^=]*=%s*([A-Fa-f0-9]+)") do
            local n = tonumber(idx)
            if n then art[n] = hex:upper() end
        end

        for i = 1, #pixels do
            if art[i] then
                pixels[i].BackgroundColor3 = Color3.fromHex(art[i])
            end
        end
    end

    startBtn.MouseButton1Click:Connect(function()
        startSmartPaint(updateBar, setProgress)
    end)

    -- Carregar artes
    local function loadArts()
        for _, c in ipairs(artScroll:GetChildren()) do 
            if c:IsA("TextButton") then c:Destroy() end 
        end

        for _, art in ipairs(ARTS) do
            if currentPlaylist == "Todas" or art.playlist == currentPlaylist then
                local btn = Instance.new("TextButton", artScroll)
                btn.Size = UDim2.new(1, -5, 0, 25)
                btn.Text = art.name
                btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
                btn.TextColor3 = Color3.new(1,1,1)
                btn.TextSize = 10
                Instance.new("UICorner", btn)

                btn.MouseButton1Click:Connect(function()
                    selectedMap = art.map
                    selectedArtName = art.name
                    
                    local artGrid = getArtSize(art.map)
                    currentGRID = artGrid
                    currentTOTAL = artGrid * artGrid
                    selectedArtSize = artGrid .. "x" .. artGrid

                    createPreview(artGrid)          -- Recria preview com tamanho correto
                    updatePreview(art.map)
                    updateInfo()

                    -- Destaque
                    for _, b in ipairs(artScroll:GetChildren()) do 
                        if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end 
                    end
                    btn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)

                    progBar.Size = UDim2.new(0, 0, 1, 0)
                    
                    local board = getMyBoard()
                    local artData = parseTextToArt(selectedMap)
                    checkArtStatus(board, artData, setProgress)
                end)
            end
        end
    end

    -- Playlists
    for _, name in ipairs(PLAYLISTS) do
        local plBtn = Instance.new("TextButton", plFrame)
        plBtn.Size = UDim2.new(0, 75, 1, 0) -- Aumentei a largura levemente
        plBtn.Text = name
        plBtn.TextScaled = true -- Garante que o texto caiba no botão sem sumir
        plBtn.TextWrapped = true
        plBtn.BackgroundColor3 = (name == "Todas") and Color3.fromRGB(70, 130, 180) or Color3.fromRGB(45, 45, 50)
        plBtn.TextColor3 = Color3.new(1,1,1)
        Instance.new("UICorner", plBtn)

        -- Prevenindo que o TextScaled deixe a fonte gigante e feia se sobrar espaço:
        local constraint = Instance.new("UITextSizeConstraint", plBtn)
        constraint.MaxTextSize = 11 

        plBtn.MouseButton1Click:Connect(function()
            currentPlaylist = name
            for _, b in ipairs(plFrame:GetChildren()) do 
                if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end 
            end
            plBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
            loadArts()
        end)
    end

    loadArts()
end

createGUI()
