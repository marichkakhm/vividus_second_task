Scenario: Verify that Pet Store API allows creating a User
When I add request headers:
| name         | value            |
| Content-Type | application/json |
Given request body: {
 "id": 22,
 "username": "Testuser",
 "firstName": "Test",
 "lastName": "Test2",
 "email": "Testuser@email.com",
 "password": "12345test",
 "phone": "534634646547",
 "userStatus": 221
}
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/user`
Then response code is equal to `200`
Scenario: Verify that Pet Store API allows login as a User
When I execute HTTP GET request for resource with URL `https://petstore.swagger.io/v2/user/login?username=TestUser&password=TestPassword`
Then response code is equal to `200`
Scenario: Verify that Pet Store API allows adding a new Pet
When I add request headers:
| name         | value             |
| Content-Type | application/json  |
Given request body: {
  "id": 101,
  "category": {
    "id": 1,
    "name": "Dogs"
  },
  "name": "doggie",
  "photoUrls": [
    "https://example.com/dog.jpg"
  ],
  "tags": [
    {
      "id": 1,
      "name": "friendly"
    }
  ],
  "status": "available"
}
When I execute HTTP POST request for resource with URL `https://petstore.swagger.io/v2/pet`
Then response code is equal to `200`
Scenario: Verify that Pet Store API allows updating Pet's name and status
When I add request headers:
| name         | value             |
| Content-Type | application/json  |
Given request body: {
  "id": 101,
  "name": "Max",
  "status": "sold"
}
When I execute HTTP PUT request for resource with URL `https://petstore.swagger.io/v2/pet`
Then response code is equal to `200`
Scenario: Verify that Pet Store API allows deleting a Pet
When I execute HTTP DELETE request for resource with URL `https://petstore.swagger.io/v2/pet/101`
Then response code is equal to `200`
