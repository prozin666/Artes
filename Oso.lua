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
        name = "Duo",
        playlist = "Memes",
        map = [[
Pixel 1 (0,0) = FEFEFE | Pixel 2 (1,0) = FDFDFD | Pixel 3 (2,0) = FEFEFE | Pixel 4 (3,0) = FEFEFE | Pixel 5 (4,0) = FEFEFE | Pixel 6 (5,0) = FEFEFE | Pixel 7 (6,0) = FEFEFE | Pixel 8 (7,0) = FDFDFD | Pixel 9 (8,0) = FEFEFE | Pixel 10 (9,0) = FEFEFE | Pixel 11 (10,0) = FDFDFD | Pixel 12 (11,0) = FEFEFE | Pixel 13 (12,0) = FEFEFE | Pixel 14 (13,0) = FEFEFD | Pixel 15 (14,0) = FEFEFE | Pixel 16 (15,0) = FEFEFE | Pixel 17 (16,0) = FEFEFE | Pixel 18 (17,0) = FEFEFE | Pixel 19 (18,0) = FEFEFE | Pixel 20 (19,0) = FEFEFE | Pixel 21 (20,0) = FEFEFD | Pixel 22 (21,0) = FEFEFE | Pixel 23 (22,0) = FEFEFE | Pixel 24 (23,0) = FEFEFE | Pixel 25 (24,0) = FEFEFE | Pixel 26 (25,0) = FEFEFE | Pixel 27 (26,0) = FEFEFE | Pixel 28 (27,0) = FEFEFE | Pixel 29 (28,0) = FEFEFE | Pixel 30 (29,0) = FEFEFE | Pixel 31 (30,0) = FEFEFE | Pixel 32 (31,0) = FEFEFE
Pixel 33 (0,1) = FEFEFE | Pixel 34 (1,1) = FEFEFD | Pixel 35 (2,1) = FEFEFD | Pixel 36 (3,1) = FEFEFE | Pixel 37 (4,1) = FEFEFD | Pixel 38 (5,1) = FEFEFD | Pixel 39 (6,1) = FEFEFD | Pixel 40 (7,1) = FEFEFD | Pixel 41 (8,1) = FEFEFE | Pixel 42 (9,1) = FEFEFE | Pixel 43 (10,1) = FEFEFE | Pixel 44 (11,1) = FEFEFE | Pixel 45 (12,1) = FEFEFD | Pixel 46 (13,1) = FEFEFD | Pixel 47 (14,1) = FDFDFC | Pixel 48 (15,1) = FEFEFD | Pixel 49 (16,1) = FEFEFD | Pixel 50 (17,1) = FEFEFD | Pixel 51 (18,1) = FEFEFD | Pixel 52 (19,1) = FEFEFE | Pixel 53 (20,1) = FDFDFD | Pixel 54 (21,1) = FEFEFE | Pixel 55 (22,1) = FDFDFD | Pixel 56 (23,1) = FEFEFE | Pixel 57 (24,1) = FEFEFD | Pixel 58 (25,1) = FEFEFD | Pixel 59 (26,1) = FEFEFD | Pixel 60 (27,1) = FEFEFD | Pixel 61 (28,1) = FEFEFE | Pixel 62 (29,1) = FEFEFE | Pixel 63 (30,1) = FEFEFD | Pixel 64 (31,1) = FEFEFE
Pixel 65 (0,2) = FDFDFD | Pixel 66 (1,2) = FEFEFC | Pixel 67 (2,2) = FEFEFD | Pixel 68 (3,2) = FDFDFD | Pixel 69 (4,2) = FEFEFE | Pixel 70 (5,2) = FEFEFD | Pixel 71 (6,2) = FDFDFD | Pixel 72 (7,2) = FEFEFE | Pixel 73 (8,2) = 010000 | Pixel 74 (9,2) = 000000 | Pixel 75 (10,2) = 000000 | Pixel 76 (11,2) = 000000 | Pixel 77 (12,2) = FDFDFD | Pixel 78 (13,2) = FEFEFE | Pixel 79 (14,2) = FEFEFE | Pixel 80 (15,2) = FDFDFC | Pixel 81 (16,2) = FEFEFE | Pixel 82 (17,2) = FEFEFE | Pixel 83 (18,2) = 010000 | Pixel 84 (19,2) = 000000 | Pixel 85 (20,2) = 50F207 | Pixel 86 (21,2) = 50F60A | Pixel 87 (22,2) = 50F60A | Pixel 88 (23,2) = 50F50B | Pixel 89 (24,2) = 010000 | Pixel 90 (25,2) = ECEAEC | Pixel 91 (26,2) = FEFEFC | Pixel 92 (27,2) = FDFDFC | Pixel 93 (28,2) = FEFEFE | Pixel 94 (29,2) = FEFEFE | Pixel 95 (30,2) = FEFEFD | Pixel 96 (31,2) = FEFEFE
Pixel 97 (0,3) = FEFEFE | Pixel 98 (1,3) = FEFEFE | Pixel 99 (2,3) = FEFEFD | Pixel 100 (3,3) = FEFEFD | Pixel 101 (4,3) = FEFEFD | Pixel 102 (5,3) = FEFEFD | Pixel 103 (6,3) = FEFEFE | Pixel 104 (7,3) = 000000 | Pixel 105 (8,3) = 10B616 | Pixel 106 (9,3) = 21C60D | Pixel 107 (10,3) = 26C80B | Pixel 108 (11,3) = 28CA0B | Pixel 109 (12,3) = 000000 | Pixel 110 (13,3) = 000000 | Pixel 111 (14,3) = 030303 | Pixel 112 (15,3) = FDFDFD | Pixel 113 (16,3) = FDFDFD | Pixel 114 (17,3) = 000000 | Pixel 115 (18,3) = 36DA0A | Pixel 116 (19,3) = 3EE00A | Pixel 117 (20,3) = 48EC09 | Pixel 118 (21,3) = 47EA08 | Pixel 119 (22,3) = 4BEB09 | Pixel 120 (23,3) = 4CED09 | Pixel 121 (24,3) = 50F10A | Pixel 122 (25,3) = 104804 | Pixel 123 (26,3) = FEFDFD | Pixel 124 (27,3) = FEFEFD | Pixel 125 (28,3) = FEFEFE | Pixel 126 (29,3) = FDFDFD | Pixel 127 (30,3) = FEFEFD | Pixel 128 (31,3) = FEFEFE
Pixel 129 (0,4) = FEFEFE | Pixel 130 (1,4) = FEFEFD | Pixel 131 (2,4) = FEFEFD | Pixel 132 (3,4) = FEFEFE | Pixel 133 (4,4) = FEFEFE | Pixel 134 (5,4) = FFFFFF | Pixel 135 (6,4) = 010101 | Pixel 136 (7,4) = 11B71B | Pixel 137 (8,4) = 11B816 | Pixel 138 (9,4) = 26C70A | Pixel 139 (10,4) = 25C70B | Pixel 140 (11,4) = 26C70B | Pixel 141 (12,4) = 27C80C | Pixel 142 (13,4) = 29C90C | Pixel 143 (14,4) = 28D105 | Pixel 144 (15,4) = 010101 | Pixel 145 (16,4) = 040403 | Pixel 146 (17,4) = 2FD00B | Pixel 147 (18,4) = 33D509 | Pixel 148 (19,4) = 3BDC07 | Pixel 149 (20,4) = 49EA09 | Pixel 150 (21,4) = 48EA09 | Pixel 151 (22,4) = 48EA09 | Pixel 152 (23,4) = 4AEB09 | Pixel 153 (24,4) = 4AEB09 | Pixel 154 (25,4) = 4AEE08 | Pixel 155 (26,4) = 000000 | Pixel 156 (27,4) = FEFEFE | Pixel 157 (28,4) = FEFEFD | Pixel 158 (29,4) = FEFEFE | Pixel 159 (30,4) = FEFEFE | Pixel 160 (31,4) = FEFEFE
Pixel 161 (0,5) = FEFEFE | Pixel 162 (1,5) = FEFEFD | Pixel 163 (2,5) = FEFEFE | Pixel 164 (3,5) = FDFDFD | Pixel 165 (4,5) = FEFEFE | Pixel 166 (5,5) = 000000 | Pixel 167 (6,5) = 0EB420 | Pixel 168 (7,5) = 11B717 | Pixel 169 (8,5) = 25C70D | Pixel 170 (9,5) = 25C70B | Pixel 171 (10,5) = 26C70C | Pixel 172 (11,5) = 26C70B | Pixel 173 (12,5) = 26C80B | Pixel 174 (13,5) = 029422 | Pixel 175 (14,5) = 039322 | Pixel 176 (15,5) = 02931F | Pixel 177 (16,5) = 2DCD0A | Pixel 178 (17,5) = 2ED00A | Pixel 179 (18,5) = 33D40A | Pixel 180 (19,5) = 49EA08 | Pixel 181 (20,5) = 48EA08 | Pixel 182 (21,5) = 48E909 | Pixel 183 (22,5) = 49EA0A | Pixel 184 (23,5) = 47E909 | Pixel 185 (24,5) = 46E807 | Pixel 186 (25,5) = A8FB21 | Pixel 187 (26,5) = 44EB06 | Pixel 188 (27,5) = 000000 | Pixel 189 (28,5) = FEFEFE | Pixel 190 (29,5) = FEFEFE | Pixel 191 (30,5) = FEFEFD | Pixel 192 (31,5) = FEFEFE
Pixel 193 (0,6) = FEFEFE | Pixel 194 (1,6) = FEFEFE | Pixel 195 (2,6) = FEFEFE | Pixel 196 (3,6) = FEFEFE | Pixel 197 (4,6) = FEFEFE | Pixel 198 (5,6) = 000000 | Pixel 199 (6,6) = 09B120 | Pixel 200 (7,6) = 11B717 | Pixel 201 (8,6) = 27C80B | Pixel 202 (9,6) = 26C80B | Pixel 203 (10,6) = 26C70B | Pixel 204 (11,6) = 26C70A | Pixel 205 (12,6) = 26C70B | Pixel 206 (13,6) = 27C80B | Pixel 207 (14,6) = 28C80C | Pixel 208 (15,6) = 2ACA0C | Pixel 209 (16,6) = 2ACB0B | Pixel 210 (17,6) = 2DCE0A | Pixel 211 (18,6) = 4BEA08 | Pixel 212 (19,6) = 4AEB08 | Pixel 213 (20,6) = 48EA09 | Pixel 214 (21,6) = 47EA09 | Pixel 215 (22,6) = 46E909 | Pixel 216 (23,6) = A8FB21 | Pixel 217 (24,6) = 42E607 | Pixel 218 (25,6) = AAFB21 | Pixel 219 (26,6) = A9FB21 | Pixel 220 (27,6) = 000000 | Pixel 221 (28,6) = FEFEFE | Pixel 222 (29,6) = FEFEFE | Pixel 223 (30,6) = FEFEFD | Pixel 224 (31,6) = FEFEFE
Pixel 225 (0,7) = FEFEFE | Pixel 226 (1,7) = FEFEFD | Pixel 227 (2,7) = FEFEFE | Pixel 228 (3,7) = FEFEFE | Pixel 229 (4,7) = FEFEFE | Pixel 230 (5,7) = 000000 | Pixel 231 (6,7) = 08AE22 | Pixel 232 (7,7) = 10B616 | Pixel 233 (8,7) = 28C90B | Pixel 234 (9,7) = 25C90B | Pixel 235 (10,7) = 26C70B | Pixel 236 (11,7) = 27C80B | Pixel 237 (12,7) = 26C80B | Pixel 238 (13,7) = 25C80A | Pixel 239 (14,7) = 27C90B | Pixel 240 (15,7) = 2ACA0B | Pixel 241 (16,7) = 2ACB0B | Pixel 242 (17,7) = 2BCE0A | Pixel 243 (18,7) = 4BEB07 | Pixel 244 (19,7) = 4AEB09 | Pixel 245 (20,7) = 49EA09 | Pixel 246 (21,7) = 46E908 | Pixel 247 (22,7) = 44E808 | Pixel 248 (23,7) = A9FB20 | Pixel 249 (24,7) = AAFB22 | Pixel 250 (25,7) = AAFB21 | Pixel 251 (26,7) = AAFB21 | Pixel 252 (27,7) = A7FB1D | Pixel 253 (28,7) = 000000 | Pixel 254 (29,7) = FEFEFE | Pixel 255 (30,7) = FEFEFD | Pixel 256 (31,7) = FEFEFE
Pixel 257 (0,8) = FEFEFE | Pixel 258 (1,8) = FEFEFE | Pixel 259 (2,8) = FEFEFD | Pixel 260 (3,8) = FEFEFD | Pixel 261 (4,8) = FEFEFE | Pixel 262 (5,8) = 000000 | Pixel 263 (6,8) = 07AD23 | Pixel 264 (7,8) = 10B716 | Pixel 265 (8,8) = 26C80B | Pixel 266 (9,8) = 25C70A | Pixel 267 (10,8) = 26C70B | Pixel 268 (11,8) = 26C70A | Pixel 269 (12,8) = 27C80A | Pixel 270 (13,8) = 26C70A | Pixel 271 (14,8) = 28C80C | Pixel 272 (15,8) = 29C90C | Pixel 273 (16,8) = 2BCB0A | Pixel 274 (17,8) = 2ACB09 | Pixel 275 (18,8) = 4BEB07 | Pixel 276 (19,8) = 49EA07 | Pixel 277 (20,8) = 48EA08 | Pixel 278 (21,8) = 47E908 | Pixel 279 (22,8) = AAFB21 | Pixel 280 (23,8) = A9FB21 | Pixel 281 (24,8) = A7FB20 | Pixel 282 (25,8) = A9FB22 | Pixel 283 (26,8) = ABFB21 | Pixel 284 (27,8) = A7FC20 | Pixel 285 (28,8) = 000000 | Pixel 286 (29,8) = FEFEFE | Pixel 287 (30,8) = FEFEFD | Pixel 288 (31,8) = FEFEFE
Pixel 289 (0,9) = FEFEFE | Pixel 290 (1,9) = FEFEFE | Pixel 291 (2,9) = FDFDFD | Pixel 292 (3,9) = FEFEFD | Pixel 293 (4,9) = FEFEFE | Pixel 294 (5,9) = 000000 | Pixel 295 (6,9) = 06AB22 | Pixel 296 (7,9) = 10B516 | Pixel 297 (8,9) = 26C80B | Pixel 298 (9,9) = 26C70A | Pixel 299 (10,9) = 25C60A | Pixel 300 (11,9) = 26C70A | Pixel 301 (12,9) = 26C70A | Pixel 302 (13,9) = 25C70A | Pixel 303 (14,9) = 27C70C | Pixel 304 (15,9) = 28C80B | Pixel 305 (16,9) = 2AC90B | Pixel 306 (17,9) = 2BCB0A | Pixel 307 (18,9) = 4BED07 | Pixel 308 (19,9) = 49EA07 | Pixel 309 (20,9) = 48EA07 | Pixel 310 (21,9) = 44EC08 | Pixel 311 (22,9) = A8FB20 | Pixel 312 (23,9) = A9FB21 | Pixel 313 (24,9) = A9FB22 | Pixel 314 (25,9) = A8FC23 | Pixel 315 (26,9) = A9FC21 | Pixel 316 (27,9) = A6FB20 | Pixel 317 (28,9) = 000000 | Pixel 318 (29,9) = FEFEFD | Pixel 319 (30,9) = FEFEFD | Pixel 320 (31,9) = FDFDFD
Pixel 321 (0,10) = FEFEFE | Pixel 322 (1,10) = FEFEFD | Pixel 323 (2,10) = FEFEFD | Pixel 324 (3,10) = FEFEFE | Pixel 325 (4,10) = FEFEFE | Pixel 326 (5,10) = 000000 | Pixel 327 (6,10) = 06AA22 | Pixel 328 (7,10) = 0FB517 | Pixel 329 (8,10) = 25C70B | Pixel 330 (9,10) = 26C70B | Pixel 331 (10,10) = 26C80B | Pixel 332 (11,10) = 25C70B | Pixel 333 (12,10) = 26C70B | Pixel 334 (13,10) = 25C70A | Pixel 335 (14,10) = 27C60C | Pixel 336 (15,10) = 29C90C | Pixel 337 (16,10) = 2AC90B | Pixel 338 (17,10) = 2ACB0A | Pixel 339 (18,10) = 4CED08 | Pixel 340 (19,10) = 4AEC08 | Pixel 341 (20,10) = 49EB08 | Pixel 342 (21,10) = 43EC07 | Pixel 343 (22,10) = A8FB22 | Pixel 344 (23,10) = 1EBE09 | Pixel 345 (24,10) = 1DBE0A | Pixel 346 (25,10) = 1BBE0B | Pixel 347 (26,10) = AAFB22 | Pixel 348 (27,10) = A8FB22 | Pixel 349 (28,10) = 59F907 | Pixel 350 (29,10) = F7F7F7 | Pixel 351 (30,10) = FEFEFD | Pixel 352 (31,10) = FEFEFE
Pixel 353 (0,11) = FEFEFE | Pixel 354 (1,11) = FEFEFD | Pixel 355 (2,11) = FEFEFD | Pixel 356 (3,11) = FEFEFD | Pixel 357 (4,11) = FEFEFE | Pixel 358 (5,11) = 000000 | Pixel 359 (6,11) = 05AA23 | Pixel 360 (7,11) = 0FB516 | Pixel 361 (8,11) = 26C70B | Pixel 362 (9,11) = 25C60A | Pixel 363 (10,11) = 26C70B | Pixel 364 (11,11) = 24C70A | Pixel 365 (12,11) = 25C70A | Pixel 366 (13,11) = 26C70B | Pixel 367 (14,11) = 26C60B | Pixel 368 (15,11) = 28CA0C | Pixel 369 (16,11) = 2BCA0C | Pixel 370 (17,11) = 2ACB09 | Pixel 371 (18,11) = 4CEC07 | Pixel 372 (19,11) = 4AEB08 | Pixel 373 (20,11) = 49EB08 | Pixel 374 (21,11) = 41EB06 | Pixel 375 (22,11) = AAFC22 | Pixel 376 (23,11) = ABFC23 | Pixel 377 (24,11) = AAFC22 | Pixel 378 (25,11) = AAFB22 | Pixel 379 (26,11) = AAFB22 | Pixel 380 (27,11) = A9FB22 | Pixel 381 (28,11) = A6FB1E | Pixel 382 (29,11) = F8F8F8 | Pixel 383 (30,11) = FEFEFD | Pixel 384 (31,11) = FEFEFE
Pixel 385 (0,12) = FEFEFE | Pixel 386 (1,12) = FEFEFE | Pixel 387 (2,12) = FEFEFD | Pixel 388 (3,12) = FEFEFC | Pixel 389 (4,12) = FEFEFE | Pixel 390 (5,12) = 000000 | Pixel 391 (6,12) = 05AA24 | Pixel 392 (7,12) = 0FB717 | Pixel 393 (8,12) = 26C70B | Pixel 394 (9,12) = 26C70B | Pixel 395 (10,12) = 25C60B | Pixel 396 (11,12) = 25C70A | Pixel 397 (12,12) = 26C80B | Pixel 398 (13,12) = 26C70B | Pixel 399 (14,12) = 27C90C | Pixel 400 (15,12) = 28C90C | Pixel 401 (16,12) = 2ACA0B | Pixel 402 (17,12) = 2BCC09 | Pixel 403 (18,12) = 4BEC08 | Pixel 404 (19,12) = 4BEC07 | Pixel 405 (20,12) = 49EB07 | Pixel 406 (21,12) = 43EB06 | Pixel 407 (22,12) = AAFC23 | Pixel 408 (23,12) = 181818 | Pixel 409 (24,12) = 181818 | Pixel 410 (25,12) = 181818 | Pixel 411 (26,12) = ADFA1E | Pixel 412 (27,12) = A8FA18 | Pixel 413 (28,12) = 030000 | Pixel 414 (29,12) = FFFFFF | Pixel 415 (30,12) = FEFEFE | Pixel 416 (31,12) = FEFEFE
Pixel 417 (0,13) = FEFEFE | Pixel 418 (1,13) = FEFEFD | Pixel 419 (2,13) = FEFEFE | Pixel 420 (3,13) = FEFEFE | Pixel 421 (4,13) = FEFEFE | Pixel 422 (5,13) = 000000 | Pixel 423 (6,13) = 05AA24 | Pixel 424 (7,13) = 0FB516 | Pixel 425 (8,13) = 27C60B | Pixel 426 (9,13) = 25C70B | Pixel 427 (10,13) = 25C60B | Pixel 428 (11,13) = 24C60A | Pixel 429 (12,13) = 26C80B | Pixel 430 (13,13) = 26C70B | Pixel 431 (14,13) = 26C70C | Pixel 432 (15,13) = 27C80B | Pixel 433 (16,13) = 2BCA0C | Pixel 434 (17,13) = 29CD09 | Pixel 435 (18,13) = 4BED07 | Pixel 436 (19,13) = 4BEC08 | Pixel 437 (20,13) = 4BEC08 | Pixel 438 (21,13) = 45EC06 | Pixel 439 (22,13) = A9FC22 | Pixel 440 (23,13) = FDFDFD | Pixel 441 (24,13) = 191818 | Pixel 442 (25,13) = 191918 | Pixel 443 (26,13) = FDFDFD | Pixel 444 (27,13) = FEFEFE | Pixel 445 (28,13) = 32CF09 | Pixel 446 (29,13) = 060701 | Pixel 447 (30,13) = FEFEFE | Pixel 448 (31,13) = FEFEFE
Pixel 449 (0,14) = FEFEFE | Pixel 450 (1,14) = FEFEFD | Pixel 451 (2,14) = FEFEFD | Pixel 452 (3,14) = FEFEFD | Pixel 453 (4,14) = FEFEFD | Pixel 454 (5,14) = 000000 | Pixel 455 (6,14) = 05AA26 | Pixel 456 (7,14) = 10B616 | Pixel 457 (8,14) = 28C80C | Pixel 458 (9,14) = 26C60B | Pixel 459 (10,14) = 26C70B | Pixel 460 (11,14) = 26C70A | Pixel 461 (12,14) = 26C70B | Pixel 462 (13,14) = 26C70B | Pixel 463 (14,14) = 26C70B | Pixel 464 (15,14) = 27C80C | Pixel 465 (16,14) = 2ACA0B | Pixel 466 (17,14) = 2ACC0A | Pixel 467 (18,14) = 4DED08 | Pixel 468 (19,14) = 4BEC07 | Pixel 469 (20,14) = 4BEC08 | Pixel 470 (21,14) = 43EC06 | Pixel 471 (22,14) = AAFB22 | Pixel 472 (23,14) = FEFDFF | Pixel 473 (24,14) = 232022 | Pixel 474 (25,14) = 222223 | Pixel 475 (26,14) = FEFEFE | Pixel 476 (27,14) = FEFEFE | Pixel 477 (28,14) = 3BDB08 | Pixel 478 (29,14) = FEC403 | Pixel 479 (30,14) = FDC604 | Pixel 480 (31,14) = 000000
Pixel 481 (0,15) = FEFEFE | Pixel 482 (1,15) = FEFEFD | Pixel 483 (2,15) = FEFEFD | Pixel 484 (3,15) = FEFEFD | Pixel 485 (4,15) = 020000 | Pixel 486 (5,15) = 02A72B | Pixel 487 (6,15) = 04A72D | Pixel 488 (7,15) = 0FB516 | Pixel 489 (8,15) = 28C70B | Pixel 490 (9,15) = 27C70B | Pixel 491 (10,15) = 29C80B | Pixel 492 (11,15) = 28C80A | Pixel 493 (12,15) = 27C80B | Pixel 494 (13,15) = 27C70B | Pixel 495 (14,15) = 28C90C | Pixel 496 (15,15) = 29C90C | Pixel 497 (16,15) = 2CCB0B | Pixel 498 (17,15) = 2BCC0A | Pixel 499 (18,15) = 4DED07 | Pixel 500 (19,15) = 4CED08 | Pixel 501 (20,15) = 4BEB09 | Pixel 502 (21,15) = 47EC07 | Pixel 503 (22,15) = ABFB22 | Pixel 504 (23,15) = A9FB21 | Pixel 505 (24,15) = AAFB21 | Pixel 506 (25,15) = ABFC21 | Pixel 507 (26,15) = B8FD3B | Pixel 508 (27,15) = FEFEFE | Pixel 509 (28,15) = 41E107 | Pixel 510 (29,15) = FDC302 | Pixel 511 (30,15) = FDC402 | Pixel 512 (31,15) = 010101
Pixel 513 (0,16) = FEFEFE | Pixel 514 (1,16) = FEFEFD | Pixel 515 (2,16) = FEFEFE | Pixel 516 (3,16) = 000000 | Pixel 517 (4,16) = 15BE1B | Pixel 518 (5,16) = 1AC017 | Pixel 519 (6,16) = 5BF00C | Pixel 520 (7,16) = 59F10C | Pixel 521 (8,16) = 25C90E | Pixel 522 (9,16) = 049924 | Pixel 523 (10,16) = 039B24 | Pixel 524 (11,16) = 29C90B | Pixel 525 (12,16) = 27C70C | Pixel 526 (13,16) = 28C80C | Pixel 527 (14,16) = 29C80C | Pixel 528 (15,16) = 2BCA0B | Pixel 529 (16,16) = 2ECC0B | Pixel 530 (17,16) = 2DCC0A | Pixel 531 (18,16) = 4DEE07 | Pixel 532 (19,16) = 4DED08 | Pixel 533 (20,16) = 4CED08 | Pixel 534 (21,16) = 4BED07 | Pixel 535 (22,16) = ABFC23 | Pixel 536 (23,16) = ABFB21 | Pixel 537 (24,16) = AAFB20 | Pixel 538 (25,16) = ABFB20 | Pixel 539 (26,16) = ABFB23 | Pixel 540 (27,16) = A9FC24 | Pixel 541 (28,16) = 4AEE08 | Pixel 542 (29,16) = FC6703 | Pixel 543 (30,16) = 010000 | Pixel 544 (31,16) = FEFEFE
Pixel 545 (0,17) = FEFEFD | Pixel 546 (1,17) = FEFEFE | Pixel 547 (2,17) = 030000 | Pixel 548 (3,17) = 15BB1F | Pixel 549 (4,17) = 15BC1E | Pixel 550 (5,17) = 5CF10B | Pixel 551 (6,17) = 5BF10C | Pixel 552 (7,17) = 5BF20E | Pixel 553 (8,17) = 50E909 | Pixel 554 (9,17) = 029826 | Pixel 555 (10,17) = 29CB0D | Pixel 556 (11,17) = 27C90D | Pixel 557 (12,17) = 70F90F | Pixel 558 (13,17) = 6EF80E | Pixel 559 (14,17) = 6EF80E | Pixel 560 (15,17) = 2DCB0C | Pixel 561 (16,17) = 2FCE0B | Pixel 562 (17,17) = 30D00A | Pixel 563 (18,17) = 4EEE07 | Pixel 564 (19,17) = 4CEE08 | Pixel 565 (20,17) = 4DED08 | Pixel 566 (21,17) = 4EED08 | Pixel 567 (22,17) = 4DEE08 | Pixel 568 (23,17) = 4CEC07 | Pixel 569 (24,17) = ABFB20 | Pixel 570 (25,17) = ABFB21 | Pixel 571 (26,17) = 4EF005 | Pixel 572 (27,17) = 4CEF05 | Pixel 573 (28,17) = 4CEF06 | Pixel 574 (29,17) = B3B1B5 | Pixel 575 (30,17) = FDFDFD | Pixel 576 (31,17) = FEFEFE
Pixel 577 (0,18) = FEFEFE | Pixel 578 (1,18) = 030302 | Pixel 579 (2,18) = 0EB822 | Pixel 580 (3,18) = 14BE1E | Pixel 581 (4,18) = 5DF30C | Pixel 582 (5,18) = 5DF10C | Pixel 583 (6,18) = 5CF20D | Pixel 584 (7,18) = 5CF00D | Pixel 585 (8,18) = 1EBF10 | Pixel 586 (9,18) = 1CBD0D | Pixel 587 (10,18) = 47EA0A | Pixel 588 (11,18) = 73F80D | Pixel 589 (12,18) = 72F80E | Pixel 590 (13,18) = 70F80C | Pixel 591 (14,18) = 71F80E | Pixel 592 (15,18) = 70F80C | Pixel 593 (16,18) = 32D20A | Pixel 594 (17,18) = 32D20A | Pixel 595 (18,18) = 4DEF06 | Pixel 596 (19,18) = 4DEE07 | Pixel 597 (20,18) = 4EEE07 | Pixel 598 (21,18) = 4FEE08 | Pixel 599 (22,18) = 50EF08 | Pixel 600 (23,18) = 50F007 | Pixel 601 (24,18) = 4EEF07 | Pixel 602 (25,18) = 4EF007 | Pixel 603 (26,18) = 4EF007 | Pixel 604 (27,18) = 4FF108 | Pixel 605 (28,18) = 4CF005 | Pixel 606 (29,18) = C5C4C8 | Pixel 607 (30,18) = FEFEFD | Pixel 608 (31,18) = FEFEFE
Pixel 609 (0,19) = FEFEFE | Pixel 610 (1,19) = 010401 | Pixel 611 (2,19) = 0EB823 | Pixel 612 (3,19) = 43E70B | Pixel 613 (4,19) = 62F30D | Pixel 614 (5,19) = 60F20D | Pixel 615 (6,19) = 16BA0C | Pixel 616 (7,19) = 1BBC0F | Pixel 617 (8,19) = 1DBE10 | Pixel 618 (9,19) = 3BE40B | Pixel 619 (10,19) = 45E90A | Pixel 620 (11,19) = 76F90E | Pixel 621 (12,19) = 73F80C | Pixel 622 (13,19) = 35DD09 | Pixel 623 (14,19) = 37DB0B | Pixel 624 (15,19) = 3CDF0A | Pixel 625 (16,19) = 36DA0A | Pixel 626 (17,19) = 35DA08 | Pixel 627 (18,19) = 4FEE07 | Pixel 628 (19,19) = 4DED09 | Pixel 629 (20,19) = 1DC20C | Pixel 630 (21,19) = 2CCF09 | Pixel 631 (22,19) = 52EF09 | Pixel 632 (23,19) = 51F108 | Pixel 633 (24,19) = 51F108 | Pixel 634 (25,19) = 50F008 | Pixel 635 (26,19) = 4FEF07 | Pixel 636 (27,19) = 50F207 | Pixel 637 (28,19) = 50F206 | Pixel 638 (29,19) = CCCBCF | Pixel 639 (30,19) = FEFEFD | Pixel 640 (31,19) = FEFEFE
Pixel 641 (0,20) = FEFEFE | Pixel 642 (1,20) = 000300 | Pixel 643 (2,20) = 1DC515 | Pixel 644 (3,20) = 42E70A | Pixel 645 (4,20) = 65F40C | Pixel 646 (5,20) = 61F20E | Pixel 647 (6,20) = 18BD0E | Pixel 648 (7,20) = 1ABC0F | Pixel 649 (8,20) = 1DBD10 | Pixel 650 (9,20) = 25CA0A | Pixel 651 (10,20) = 48EA09 | Pixel 652 (11,20) = 3AE60B | Pixel 653 (12,20) = 32D40B | Pixel 654 (13,20) = 38DB0B | Pixel 655 (14,20) = 3CDE09 | Pixel 656 (15,20) = 41E309 | Pixel 657 (16,20) = 46E909 | Pixel 658 (17,20) = 4DED08 | Pixel 659 (18,20) = 4EEF08 | Pixel 660 (19,20) = 4DEE08 | Pixel 661 (20,20) = 1CC10B | Pixel 662 (21,20) = 1CC10B | Pixel 663 (22,20) = 52F207 | Pixel 664 (23,20) = 50F107 | Pixel 665 (24,20) = 4FF006 | Pixel 666 (25,20) = 50F007 | Pixel 667 (26,20) = 4FF108 | Pixel 668 (27,20) = 1BC409 | Pixel 669 (28,20) = 4EF107 | Pixel 670 (29,20) = CAC9CD | Pixel 671 (30,20) = FEFEFD | Pixel 672 (31,20) = FDFDFD
Pixel 673 (0,21) = FDFDFD | Pixel 674 (1,21) = 000401 | Pixel 675 (2,21) = 1CBF15 | Pixel 676 (3,21) = 43E709 | Pixel 677 (4,21) = 42E709 | Pixel 678 (5,21) = 40E60A | Pixel 679 (6,21) = 19BB0D | Pixel 680 (7,21) = 1ABD10 | Pixel 681 (8,21) = 1BBC0F | Pixel 682 (9,21) = 2AC90D | Pixel 683 (10,21) = 2CCC0D | Pixel 684 (11,21) = 2FD10C | Pixel 685 (12,21) = 34D60B | Pixel 686 (13,21) = 3ADC09 | Pixel 687 (14,21) = 3FE10A | Pixel 688 (15,21) = 45E809 | Pixel 689 (16,21) = 4CEC0A | Pixel 690 (17,21) = 4EED09 | Pixel 691 (18,21) = 4FEE09 | Pixel 692 (19,21) = 4EEE08 | Pixel 693 (20,21) = 1DC10B | Pixel 694 (21,21) = 1DC10A | Pixel 695 (22,21) = 52F306 | Pixel 696 (23,21) = 51F107 | Pixel 697 (24,21) = 50F106 | Pixel 698 (25,21) = 51F108 | Pixel 699 (26,21) = 1CC308 | Pixel 700 (27,21) = 9FFC1E | Pixel 701 (28,21) = A1FB1C | Pixel 702 (29,21) = CFCED2 | Pixel 703 (30,21) = FEFEFD | Pixel 704 (31,21) = FEFEFE
Pixel 705 (0,22) = FEFEFE | Pixel 706 (1,22) = 000402 | Pixel 707 (2,22) = 1DC216 | Pixel 708 (3,22) = 44E809 | Pixel 709 (4,22) = 43E80A | Pixel 710 (5,22) = 42E70A | Pixel 711 (6,22) = 1ABC0E | Pixel 712 (7,22) = 1ABC0F | Pixel 713 (8,22) = 1BBD10 | Pixel 714 (9,22) = 2ACA0D | Pixel 715 (10,22) = 2BCC0C | Pixel 716 (11,22) = 30D10C | Pixel 717 (12,22) = 35D60A | Pixel 718 (13,22) = 3DDE0B | Pixel 719 (14,22) = 41E20A | Pixel 720 (15,22) = 49E909 | Pixel 721 (16,22) = 4EED09 | Pixel 722 (17,22) = 4EED08 | Pixel 723 (18,22) = 4FEE08 | Pixel 724 (19,22) = 4EEE08 | Pixel 725 (20,22) = 1DC10B | Pixel 726 (21,22) = 1DC20B | Pixel 727 (22,22) = 53F307 | Pixel 728 (23,22) = 51F108 | Pixel 729 (24,22) = 51F007 | Pixel 730 (25,22) = 50F109 | Pixel 731 (26,22) = 1DC109 | Pixel 732 (27,22) = A2FB1F | Pixel 733 (28,22) = A1FB1C | Pixel 734 (29,22) = C8C8CB | Pixel 735 (30,22) = FEFEFD | Pixel 736 (31,22) = FEFEFE
Pixel 737 (0,23) = FEFEFE | Pixel 738 (1,23) = 000301 | Pixel 739 (2,23) = 05AB2A | Pixel 740 (3,23) = 45E80A | Pixel 741 (4,23) = 43E70B | Pixel 742 (5,23) = 26D20B | Pixel 743 (6,23) = 1ABC0E | Pixel 744 (7,23) = 19BC0F | Pixel 745 (8,23) = 1BBB10 | Pixel 746 (9,23) = 29C90C | Pixel 747 (10,23) = 2BCB0C | Pixel 748 (11,23) = 2FD00B | Pixel 749 (12,23) = 35D70A | Pixel 750 (13,23) = 3CDD09 | Pixel 751 (14,23) = 42E30A | Pixel 752 (15,23) = 49E909 | Pixel 753 (16,23) = 4EEC09 | Pixel 754 (17,23) = 4DEC08 | Pixel 755 (18,23) = 4FEE08 | Pixel 756 (19,23) = 4DEF08 | Pixel 757 (20,23) = 1DC10A | Pixel 758 (21,23) = 1DC20A | Pixel 759 (22,23) = 50F206 | Pixel 760 (23,23) = 52F009 | Pixel 761 (24,23) = 51F108 | Pixel 762 (25,23) = 53F30A | Pixel 763 (26,23) = 1FC50A | Pixel 764 (27,23) = 4FF007 | Pixel 765 (28,23) = 285C03 | Pixel 766 (29,23) = FFFFFF | Pixel 767 (30,23) = FEFEFD | Pixel 768 (31,23) = FEFEFE
Pixel 769 (0,24) = FEFEFE | Pixel 770 (1,24) = 000000 | Pixel 771 (2,24) = 06AC2A | Pixel 772 (3,24) = 13BA1B | Pixel 773 (4,24) = 41E80B | Pixel 774 (5,24) = 29D30A | Pixel 775 (6,24) = 039227 | Pixel 776 (7,24) = 1BBD0E | Pixel 777 (8,24) = 1ABC11 | Pixel 778 (9,24) = 1BBB11 | Pixel 779 (10,24) = 2CCB0D | Pixel 780 (11,24) = 2FD00C | Pixel 781 (12,24) = 35D70A | Pixel 782 (13,24) = 3BDD0A | Pixel 783 (14,24) = 40E20A | Pixel 784 (15,24) = 46E80A | Pixel 785 (16,24) = 4AEC09 | Pixel 786 (17,24) = 4DEB09 | Pixel 787 (18,24) = 4FEE08 | Pixel 788 (19,24) = 4EEE07 | Pixel 789 (20,24) = 1CC109 | Pixel 790 (21,24) = 1DC20B | Pixel 791 (22,24) = 4FF008 | Pixel 792 (23,24) = 53F008 | Pixel 793 (24,24) = 1DBD0A | Pixel 794 (25,24) = 53F606 | Pixel 795 (26,24) = 50F007 | Pixel 796 (27,24) = 50F108 | Pixel 797 (28,24) = 000000 | Pixel 798 (29,24) = FEFEFD | Pixel 799 (30,24) = FEFEFD | Pixel 800 (31,24) = FDFDFD
Pixel 801 (0,25) = FEFEFD | Pixel 802 (1,25) = F7F7F7 | Pixel 803 (2,25) = 05AB29 | Pixel 804 (3,25) = 16BC19 | Pixel 805 (4,25) = 15BD19 | Pixel 806 (5,25) = 29D40B | Pixel 807 (6,25) = 029224 | Pixel 808 (7,25) = 1DC112 | Pixel 809 (8,25) = 1BBD10 | Pixel 810 (9,25) = 1BBD10 | Pixel 811 (10,25) = 1BBD10 | Pixel 812 (11,25) = 2ECE0B | Pixel 813 (12,25) = 31D30B | Pixel 814 (13,25) = 38DA0A | Pixel 815 (14,25) = 3DDF0A | Pixel 816 (15,25) = 43E60A | Pixel 817 (16,25) = 47E90B | Pixel 818 (17,25) = 4BEA09 | Pixel 819 (18,25) = 4EED08 | Pixel 820 (19,25) = 4DEE08 | Pixel 821 (20,25) = 1DC10A | Pixel 822 (21,25) = 1FC20C | Pixel 823 (22,25) = 47EB08 | Pixel 824 (23,25) = 1EC00A | Pixel 825 (24,25) = 1CC008 | Pixel 826 (25,25) = 4FEF08 | Pixel 827 (26,25) = 50F008 | Pixel 828 (27,25) = 010101 | Pixel 829 (28,25) = 000000 | Pixel 830 (29,25) = FEFEFC | Pixel 831 (30,25) = FEFEFD | Pixel 832 (31,25) = FEFEFE
Pixel 833 (0,26) = FEFEFE | Pixel 834 (1,26) = FEFEFD | Pixel 835 (2,26) = 010000 | Pixel 836 (3,26) = 08AE27 | Pixel 837 (4,26) = 13BA1B | Pixel 838 (5,26) = 13B81A | Pixel 839 (6,26) = 2AD10C | Pixel 840 (7,26) = 028F27 | Pixel 841 (8,26) = 12AB18 | Pixel 842 (9,26) = 19BC13 | Pixel 843 (10,26) = 17BC13 | Pixel 844 (11,26) = 16BF14 | Pixel 845 (12,26) = 33D30C | Pixel 846 (13,26) = 37D809 | Pixel 847 (14,26) = 3ADD0A | Pixel 848 (15,26) = 40E30A | Pixel 849 (16,26) = 45E809 | Pixel 850 (17,26) = 49E90A | Pixel 851 (18,26) = 4AEB0A | Pixel 852 (19,26) = 49EB09 | Pixel 853 (20,26) = 1DC10C | Pixel 854 (21,26) = 1BC10D | Pixel 855 (22,26) = 16BE0D | Pixel 856 (23,26) = 21C608 | Pixel 857 (24,26) = 4FEE09 | Pixel 858 (25,26) = 4BEC09 | Pixel 859 (26,26) = 010101 | Pixel 860 (27,26) = FB9601 | Pixel 861 (28,26) = FAB801 | Pixel 862 (29,26) = FFFFFF | Pixel 863 (30,26) = FEFEFD | Pixel 864 (31,26) = FEFEFE
Pixel 865 (0,27) = FEFEFE | Pixel 866 (1,27) = FEFEFD | Pixel 867 (2,27) = FDFDFD | Pixel 868 (3,27) = 000000 | Pixel 869 (4,27) = 04A72D | Pixel 870 (5,27) = 05AA2F | Pixel 871 (6,27) = 07AE28 | Pixel 872 (7,27) = 1DC319 | Pixel 873 (8,27) = 028E27 | Pixel 874 (9,27) = 16BD16 | Pixel 875 (10,27) = 14BA1C | Pixel 876 (11,27) = 13BB1B | Pixel 877 (12,27) = 23C811 | Pixel 878 (13,27) = 24C810 | Pixel 879 (14,27) = 25C90F | Pixel 880 (15,27) = 24C90F | Pixel 881 (16,27) = 25CA0E | Pixel 882 (17,27) = 25CB0E | Pixel 883 (18,27) = 1BBF13 | Pixel 884 (19,27) = 40E20C | Pixel 885 (20,27) = 40E20C | Pixel 886 (21,27) = 3DE10E | Pixel 887 (22,27) = 3ADD10 | Pixel 888 (23,27) = 34D70D | Pixel 889 (24,27) = 31D20F | Pixel 890 (25,27) = 030303 | Pixel 891 (26,27) = FB8B03 | Pixel 892 (27,27) = FDB602 | Pixel 893 (28,27) = FDBB02 | Pixel 894 (29,27) = 0E0801 | Pixel 895 (30,27) = FDFDFD | Pixel 896 (31,27) = FEFEFE
Pixel 897 (0,28) = FDFDFD | Pixel 898 (1,28) = FEFEFD | Pixel 899 (2,28) = FEFEFD | Pixel 900 (3,28) = FEFEFE | Pixel 901 (4,28) = 010000 | Pixel 902 (5,28) = 04A430 | Pixel 903 (6,28) = 04A431 | Pixel 904 (7,28) = 04A233 | Pixel 905 (8,28) = 04A132 | Pixel 906 (9,28) = 039028 | Pixel 907 (10,28) = 12B91B | Pixel 908 (11,28) = 11B91C | Pixel 909 (12,28) = 11B91D | Pixel 910 (13,28) = 11B91C | Pixel 911 (14,28) = 10B81B | Pixel 912 (15,28) = 11B81B | Pixel 913 (16,28) = 11B91A | Pixel 914 (17,28) = 11BA1A | Pixel 915 (18,28) = 13BB16 | Pixel 916 (19,28) = 12BA19 | Pixel 917 (20,28) = 12BA19 | Pixel 918 (21,28) = 13BA19 | Pixel 919 (22,28) = 14BA1A | Pixel 920 (23,28) = 12B718 | Pixel 921 (24,28) = 18B91A | Pixel 922 (25,28) = F47B03 | Pixel 923 (26,28) = FB9004 | Pixel 924 (27,28) = FDB402 | Pixel 925 (28,28) = FDB302 | Pixel 926 (29,28) = 201201 | Pixel 927 (30,28) = FEFEFE | Pixel 928 (31,28) = FEFEFE
Pixel 929 (0,29) = FEFEFE | Pixel 930 (1,29) = FEFEFC | Pixel 931 (2,29) = FEFEFD | Pixel 932 (3,29) = FEFEFD | Pixel 933 (4,29) = FEFEFE | Pixel 934 (5,29) = FDFCFC | Pixel 935 (6,29) = FDFDFD | Pixel 936 (7,29) = 000000 | Pixel 937 (8,29) = 000000 | Pixel 938 (9,29) = 000000 | Pixel 939 (10,29) = 000000 | Pixel 940 (11,29) = 000000 | Pixel 941 (12,29) = 000000 | Pixel 942 (13,29) = 000000 | Pixel 943 (14,29) = 000000 | Pixel 944 (15,29) = 000000 | Pixel 945 (16,29) = 000000 | Pixel 946 (17,29) = 000000 | Pixel 947 (18,29) = 000000 | Pixel 948 (19,29) = 000000 | Pixel 949 (20,29) = 000000 | Pixel 950 (21,29) = 000000 | Pixel 951 (22,29) = 000000 | Pixel 952 (23,29) = FEFEFE | Pixel 953 (24,29) = 010000 | Pixel 954 (25,29) = FD7205 | Pixel 955 (26,29) = FC8801 | Pixel 956 (27,29) = FC8D02 | Pixel 957 (28,29) = 000000 | Pixel 958 (29,29) = FEFEFE | Pixel 959 (30,29) = FEFEFD | Pixel 960 (31,29) = FEFEFE
Pixel 961 (0,30) = FEFEFE | Pixel 962 (1,30) = FEFEFE | Pixel 963 (2,30) = FEFEFD | Pixel 964 (3,30) = FEFEFD | Pixel 965 (4,30) = FEFEFD | Pixel 966 (5,30) = FEFEFE | Pixel 967 (6,30) = FEFEFE | Pixel 968 (7,30) = FEFEFD | Pixel 969 (8,30) = FEFEFE | Pixel 970 (9,30) = FEFEFE | Pixel 971 (10,30) = FEFEFE | Pixel 972 (11,30) = FEFEFE | Pixel 973 (12,30) = FEFEFE | Pixel 974 (13,30) = FEFEFE | Pixel 975 (14,30) = FEFEFE | Pixel 976 (15,30) = FEFEFE | Pixel 977 (16,30) = FEFEFE | Pixel 978 (17,30) = FEFEFE | Pixel 979 (18,30) = FEFEFE | Pixel 980 (19,30) = FEFEFE | Pixel 981 (20,30) = FEFEFE | Pixel 982 (21,30) = FEFEFE | Pixel 983 (22,30) = FEFEFE | Pixel 984 (23,30) = FEFEFE | Pixel 985 (24,30) = FDFDFD | Pixel 986 (25,30) = 000000 | Pixel 987 (26,30) = 000000 | Pixel 988 (27,30) = 000000 | Pixel 989 (28,30) = FDFDFD | Pixel 990 (29,30) = FEFEFC | Pixel 991 (30,30) = FEFEFE | Pixel 992 (31,30) = FEFEFE
Pixel 993 (0,31) = FEFEFE | Pixel 994 (1,31) = FEFEFE | Pixel 995 (2,31) = FEFEFD | Pixel 996 (3,31) = FEFEFD | Pixel 997 (4,31) = FEFEFE | Pixel 998 (5,31) = FEFEFD | Pixel 999 (6,31) = FEFEFE | Pixel 1000 (7,31) = FEFEFE | Pixel 1001 (8,31) = FEFEFE | Pixel 1002 (9,31) = FEFEFE | Pixel 1003 (10,31) = FEFEFE | Pixel 1004 (11,31) = FEFEFE | Pixel 1005 (12,31) = FEFEFD | Pixel 1006 (13,31) = FEFEFE | Pixel 1007 (14,31) = FEFEFD | Pixel 1008 (15,31) = FEFEFD | Pixel 1009 (16,31) = FEFEFD | Pixel 1010 (17,31) = FEFEFE | Pixel 1011 (18,31) = FEFEFE | Pixel 1012 (19,31) = FEFEFD | Pixel 1013 (20,31) = FEFEFE | Pixel 1014 (21,31) = FEFEFD | Pixel 1015 (22,31) = FEFEFE | Pixel 1016 (23,31) = FEFEFE | Pixel 1017 (24,31) = FEFEFE | Pixel 1018 (25,31) = FEFEFE | Pixel 1019 (26,31) = FEFEFE | Pixel 1020 (27,31) = FEFEFE | Pixel 1021 (28,31) = FEFEFD | Pixel 1022 (29,31) = FEFEFE | Pixel 1023 (30,31) = FEFEFE | Pixel 1024 (31,31) = FDFDFD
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
