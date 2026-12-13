#include <gtest/gtest.h>
#include "hello.hpp"

TEST(HelloTest, BasicAddition) {
    EXPECT_EQ(hello::add(2, 3), 5);
    EXPECT_EQ(hello::add(-1, 1), 0);
}

TEST(HelloTest, Greeting) {
    EXPECT_EQ(hello::greeting(), "Hello, World!");
}
