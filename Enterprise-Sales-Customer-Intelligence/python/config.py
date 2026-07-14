"""
Project Configuration
Enterprise Sales & Customer Intelligence Platform
"""

# ----------------------------
# INDIA STATE -> CITY MAPPING
# ----------------------------

INDIA_LOCATIONS = {

    "Karnataka": [
        "Bengaluru",
        "Mysuru",
        "Mangaluru",
        "Hubli"
    ],

    "Maharashtra": [
        "Mumbai",
        "Pune",
        "Nagpur",
        "Nashik"
    ],

    "Delhi": [
        "New Delhi"
    ],

    "Tamil Nadu": [
        "Chennai",
        "Coimbatore",
        "Madurai"
    ],

    "Telangana": [
        "Hyderabad",
        "Warangal"
    ],

    "Gujarat": [
        "Ahmedabad",
        "Surat",
        "Vadodara"
    ],

    "West Bengal": [
        "Kolkata",
        "Howrah"
    ],

    "Rajasthan": [
        "Jaipur",
        "Udaipur",
        "Jodhpur"
    ],

    "Punjab": [
        "Ludhiana",
        "Amritsar"
    ],

    "Kerala": [
        "Kochi",
        "Thiruvananthapuram"
    ]
}

# ---------------------------------
# PRODUCT CATALOG
# ---------------------------------

PRODUCT_CATALOG = {

    "Smartphones": {
        "Apple": [
            ("iPhone 16", 79999),
            ("iPhone 16 Plus", 89999),
            ("iPhone 16 Pro", 119999)
        ],
        "Samsung": [
            ("Galaxy S25", 74999),
            ("Galaxy S25+", 89999),
            ("Galaxy S25 Ultra", 124999)
        ],
        "OnePlus": [
            ("OnePlus 13", 69999),
            ("OnePlus Nord 5", 32999)
        ]
    },

    "Laptops": {
        "Apple": [
            ("MacBook Air M4", 114999),
            ("MacBook Pro M4", 169999)
        ],
        "Dell": [
            ("Inspiron 15", 64999),
            ("XPS 13", 139999)
        ],
        "Lenovo": [
            ("ThinkPad X1", 129999),
            ("IdeaPad Slim 5", 68999)
        ]
    },

    "Headphones": {
        "Sony": [
            ("WH-1000XM6", 29999)
        ],
        "Apple": [
            ("AirPods Pro 2", 24999)
        ],
        "Boat": [
            ("Airdopes 311", 1999)
        ]
    },

    "Smart Watches": {
        "Apple": [
            ("Apple Watch Series 10", 49999)
        ],
        "Samsung": [
            ("Galaxy Watch 7", 32999)
        ],
        "Noise": [
            ("Noise ColorFit Pro", 4999)
        ]
    }
}
# ---------------------------------
# EMPLOYEE STRUCTURE
# ---------------------------------

EMPLOYEE_STRUCTURE = {

    "Sales": {
        "Intern": (15000, 25000),
        "Executive": (30000, 50000),
        "Senior Executive": (50000, 70000),
        "Team Lead": (70000, 90000),
        "Manager": (90000, 130000)
    },

    "Marketing": {
        "Executive": (30000, 50000),
        "Senior Executive": (50000, 70000),
        "Manager": (80000, 120000)
    },

    "Finance": {
        "Executive": (35000, 55000),
        "Senior Executive": (55000, 75000),
        "Manager": (90000, 130000)
    },

    "Human Resources": {
        "Executive": (30000, 50000),
        "Manager": (80000, 120000)
    },

    "Operations": {
        "Executive": (35000, 55000),
        "Senior Executive": (55000, 75000),
        "Manager": (90000, 130000)
    },

    "IT": {
        "Software Engineer": (50000, 80000),
        "Senior Software Engineer": (80000, 120000),
        "Engineering Manager": (120000, 180000)
    },

    "Business Intelligence": {
        "Data Analyst": (45000, 70000),
        "Senior Data Analyst": (70000, 100000),
        "Analytics Manager": (100000, 150000)
    }

}