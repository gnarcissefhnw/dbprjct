(function () {
  const payload = window.RESULTS_CHART_DATA;
  const canvas = document.getElementById("resultsChart");
  const toggleBtn = document.getElementById("toggleChartTypeBtn");

  if (!canvas || !payload || !Array.isArray(payload.labels) || payload.labels.length === 0) {
    return;
  }

  const palette = [
    "#e84a8a",
    "#7c3aed",
    "#eab308",
    "#d946ef",
    "#a855f7",
    "#f43f5e",
    "#f59e0b",
    "#6366f1",
  ];

  let currentType = "bar";
  let chartInstance = null;

  function buildConfig(chartType) {
    const isBar = chartType === "bar";
    return {
      type: chartType,
      data: {
        labels: payload.labels,
        datasets: [
          {
            label: "Matching Records",
            data: payload.values,
            backgroundColor: payload.labels.map((_, idx) => palette[idx % palette.length]),
            borderColor: "#ffffff",
            borderWidth: 1.5,
          },
        ],
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: {
            display: !isBar,
          },
        },
        scales: isBar
          ? {
              y: {
                beginAtZero: true,
                ticks: { precision: 0 },
              },
            }
          : {},
      },
    };
  }

  function renderChart(chartType) {
    if (chartInstance) {
      chartInstance.destroy();
    }
    chartInstance = new Chart(canvas.getContext("2d"), buildConfig(chartType));
  }

  renderChart(currentType);

  if (toggleBtn) {
    toggleBtn.addEventListener("click", () => {
      currentType = currentType === "bar" ? "doughnut" : "bar";
      renderChart(currentType);
    });
  }
})();

