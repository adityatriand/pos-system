<template>
  <div class="flex flex-row justify-between w-[100%] items-center">
    <h1 class="text-3xl font-bold text-gray-900">Dashboard</h1>
    <DateRangePicker :initialStartDate="dateRange.start_date" :initialEndDate="dateRange.end_date"
      @update-date-range="updateDateRange" direction="row" />
  </div>

  <!-- Summary Cards -->
  <SummaryCards v-if="summary" :summary="{
    total_revenue: Number(summary.total_revenue),
    total_service_charge: Number(summary.total_service_charge),
    total_transactions: Number(summary.total_transactions)
  }" />

  <!-- Chart Statistics -->
  <div class="grid grid-cols-1 gap-5 sm:grid-cols-2">
    <RevenueTrend />
  </div>

</template>

<script setup lang="ts">
import { dashboardApi } from '@/api'
import DateRangePicker from '@/components/date/DateRangePicker.vue'
import type { BranchRevenue, DashboardSummary, TopItem } from '@/types'
import { onMounted, reactive, ref } from 'vue'
import RevenueTrend from './dashboard/RevenueTrend.vue'
import SummaryCards from './dashboard/SummaryCards.vue'

const summary = ref<DashboardSummary>()
const topItems = ref<TopItem[]>([])
const branchRevenue = ref<BranchRevenue[]>([])
const inventoryStatus = ref<any>()

const dateRange = reactive({
  start_date: '',
  end_date: '',
})

const updateDateRange = (newRange: { start_date: string; end_date: string }) => {
  dateRange.start_date = newRange.start_date
  dateRange.end_date = newRange.end_date
  fetchData()
}

const resetDateRange = () => {
  const today = new Date().toISOString().split('T')[0]
  dateRange.start_date = today
  dateRange.end_date = today
  fetchData()
}

const fetchData = async () => {
  try {
    const params = {
      start_date: dateRange.start_date || undefined,
      end_date: dateRange.end_date || undefined,
    }

    const [summaryRes, topItemsRes, branchRevenueRes, inventoryRes] = await Promise.all([
      dashboardApi.getSummary(params),
      dashboardApi.getTopItems({ ...params, limit: 5 }),
      dashboardApi.getBranchRevenue(params),
      dashboardApi.getInventoryStatus(),
    ])

    summary.value = summaryRes.data
    topItems.value = topItemsRes.data
    branchRevenue.value = branchRevenueRes.data
    inventoryStatus.value = inventoryRes.data
  } catch (error) {
    console.error('Error fetching dashboard data:', error)
  }
}

onMounted(() => {
  resetDateRange()
})
</script>