import random

# =====================================
# PAYMENT METHODS
# =====================================

PAYMENT_METHODS = {
    "UPI": 48,
    "Credit Card": 22,
    "Debit Card": 16,
    "Net Banking": 8,
    "Cash": 6
}

# =====================================
# ORDER STATUS
# =====================================

ORDER_STATUS = {
    "Delivered": 91,
    "Cancelled": 4,
    "Returned": 3,
    "Refunded": 2
}

# =====================================
# BRAND DISCOUNTS
# (Realistic Maximum Discounts)
# =====================================

BRAND_DISCOUNTS = {

    "Apple": (0, 5),

    "Samsung": (3, 8),

    "OnePlus": (5, 10),

    "Sony": (5, 10),

    "Boat": (10, 18),

    "Dell": (5, 12),

    "Lenovo": (5, 12),

    "HP": (5, 12),

    "LG": (8, 15),

    "Noise": (8, 18)

}

# =====================================
# CATEGORY POPULARITY
# =====================================

CATEGORY_WEIGHTS = {

    "Smartphones": 40,

    "Headphones": 35,

    "Smart Watches": 30,

    "Laptops": 20

}

# =====================================
# QUANTITY RULES
# =====================================

CATEGORY_QUANTITY = {

    "Smartphones": (1, 1),

    "Laptops": (1, 1),

    "Headphones": (1, 3),

    "Smart Watches": (1, 2)

}

# =====================================
# PAYMENT METHOD
# =====================================

def choose_payment():

    return random.choices(
        population=list(PAYMENT_METHODS.keys()),
        weights=list(PAYMENT_METHODS.values()),
        k=1
    )[0]

# =====================================
# ORDER STATUS
# =====================================

def choose_order_status():

    return random.choices(
        population=list(ORDER_STATUS.keys()),
        weights=list(ORDER_STATUS.values()),
        k=1
    )[0]

# =====================================
# DISCOUNT
# =====================================

def get_discount(brand):

    low, high = BRAND_DISCOUNTS.get(
        brand,
        (5, 10)
    )

    return random.randint(low, high)

# =====================================
# QUANTITY
# =====================================

def get_quantity(category):

    low, high = CATEGORY_QUANTITY.get(
        category,
        (1, 2)
    )

    return random.randint(low, high)