<template>
    <div class="card flex flex-col gap-4">
        <dt class="text-sm font-medium text-gray-500 truncate">
            Revenue Trend
        </dt>
        <dd>
            <Line :data="revenueData" :options="options" />
        </dd>
    </div>
</template>

<script setup>
import {
    CategoryScale,
    Chart as ChartJS,
    Legend,
    LinearScale,
    LineElement,
    PointElement,
    Title,
    Tooltip,
} from "chart.js";
import { Line } from "vue-chartjs";

// Register modules
ChartJS.register(Title, Tooltip, Legend, LineElement, CategoryScale, LinearScale, PointElement);

// Example data
const revenueData = {
    labels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"],
    datasets: [
        {
            label: "Revenue",
            data: [1200000, 1500000, 1000000, 1800000, 2200000, 2000000, 2500000],
            borderColor: "#4ade80",
            backgroundColor: "rgba(74, 222, 128, 0.2)",
            tension: 0.4,
            fill: true,
        },
    ],
};

const options = {
    responsive: true,
    plugins: {
        legend: { display: true, position: "bottom" },
    },
    scales: {
        y: {
            ticks: {
                callback: (value) => "Rp " + value.toLocaleString(),
            },
        },
    },
};
</script>
