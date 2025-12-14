import React from "react";
import { createRoot } from "react-dom/client";
import LeftHeader from "./component/LeftHeader";

function NavigationBar() {
  // TODO: Actually implement a navigation bar
  return <h1>Hello from React!</h1>;
}
function Left_Header() {
  return (
    <>
      <LeftHeader />
    </>
  );
}

// Tạo một component cha để gom cả hai
function App() {
  return (
    <>
      <NavigationBar />
      <Left_Header />
    </>
  );
}

const domNode = document.getElementById("navigation");
const root = createRoot(domNode);
root.render(<App />);
