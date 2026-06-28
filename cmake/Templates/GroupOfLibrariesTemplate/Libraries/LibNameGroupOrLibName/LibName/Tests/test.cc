#include <gtest/gtest.h>

class TestSuite : public testing::Test{



};



// Demonstrate some basic assertions.
TEST_F(TestSuite, TestName) {

  EXPECT_TRUE(true);
}
