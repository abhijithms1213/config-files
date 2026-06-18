the response of *estimate d-charge* here showing a shop exceeded in warning section but didn't notified in failedshop list
{
  "success": true,
  "statusCode": 200,
  "message": "Cart fetched successfully",
  "data": {
    "cart": [
      {
        "cartCategoryName": "Grocery",
        "shopsCartList": [
          {
            "shop_order_gen_field": "msupermarket01",
            "shopId": "69f98b8b15c086a4bd5020b4",
            "shopName": "msupermarket01",
            "shopImage": "",
            "commissionType": "bill",
            "commissionMode": "price",
            "commissionValue": "15",
            "platformPrice": 2,
            "deliveryCharge": 30,
            "openingTime": "09:00",
            "closingTime": "22:00",
            "country": "India",
            "currency": "INR",
            "products": [
              {
                "productId": {
                  "_id": "69f98ba715c086a4bd503e96",
                  "shopId": "69f98b8b15c086a4bd5020b4",
                  "masterProductId": "69bd36e4d406b12773f49ac1",
                  "productName": "Popees Baby Soap",
                  "brand": "Popees",
                  "category": "Baby Care",
                  "subCategory": "Baby Wash",
                  "imageUrl": "https://www.myn.in.net/api/images/master-products/master_69bd36e4d406b12773f49ac1_main.png",
                  "s3Key": "master-products/master_69bd36e4d406b12773f49ac1_main.png",
                  "categoryId": "cat_1777961892937_808",
                  "subcategoryId": "subcat_1777961892939_845",
                  "offerActive": false,
                  "popular": false,
                  "status": "Active",
                  "imageStatus": "None",
                  "updating_dates": [],
                  "variants": [
                    {
                      "mrp": 0,
                      "appPrice": 0,
                      "cgst": 0,
                      "sgst": 0,
                      "unit": "100g",
                      "base_price": 59,
                      "compare_at_price": 59,
                      "supplierPrice": 57,
                      "is_inclusive_tax": true,
                      "taxRate": 18,
                      "mynCommission": 0,
                      "offerPrice": 0,
                      "isOfferActive": false,
                      "isTopVariant": false,
                      "imageUrl": "https://www.myn.in.net/api/images/master-products/master_69bd36e4d406b12773f49ac1_var_69bd36e4d406b12773f49ac2.png",
                      "_id": "69bd36e4d406b12773f49ac2"
                    }
                  ],
                  "__v": 0,
                  "createdAt": "2026-05-05T06:18:15.327Z",
                  "updatedAt": "2026-05-05T06:18:15.327Z"
                },
                "cartItemId": "69ff1b626ef43d7f0fd5fa0c",
                "productName": "Popees Baby Soap",
                "category": "Baby Care",
                "subCategory": "Baby Wash",
                "quantity": 1,
                "variantUnit": "100g",
                "base_price": 59,
                "compare_at_price": 59,
                "supplierPrice": 57,
                "basePrice": 50,
                "taxBreakdown": [
                  {
                    "taxName": "CGST",
                    "taxRate": 9,
                    "taxAmount": 4.5
                  },
                  {
                    "taxName": "SGST",
                    "taxRate": 9,
                    "taxAmount": 4.5
                  }
                ],
                "mynCommission": 0,
                "itemTotal": 50,
                "itemTaxTotal": 9,
                "itemSubTotal": 59,
                "imageUrl": "https://www.myn.in.net/api/images/master-products/master_69bd36e4d406b12773f49ac1_main.png"
              }
            ],
            "itemsTotal": 50,
            "taxAmount": 9,
            "total": 59,
            "isFailedShop": false
          }
        ]
      }
    ],
    "summary": {
      "itemsTotal": 50,
      "taxTotal": 9,
      "deliveryCharge": 0,
      "platformPrice": 2,
      "tip": 0,
      "grandTotal": 61
    },
    "deliveryErrors": [
      "A route segment (5800.36 km) exceeds the maximum allowed distance of 15 km."
    ]
  },
  "timestamp": "2026-05-21T10:35:53.054Z"
}