"use client";

export default function Home() {
  return (
    <div>
      <button
        onClick={() => window.open("/api/cities", "_blank")}
        style={{
          padding: "10px 20px",
          fontSize: "18px",
          cursor: "pointer",
          marginTop: "40px"
        }}
      >
        Open /api/cities in New Tab
      </button>
    </div>
  );
}
