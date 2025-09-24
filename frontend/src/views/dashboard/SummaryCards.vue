<template>
    <div class="grid grid-cols-1 gap-5 sm:grid-cols-3">
        <div v-for="value in Object.entries(summary)" :key="`summary-card-${value[0]}`"
            class="card flex flex-col gap-4">
            <dt class="text-sm font-medium text-gray-500 truncate capitalize">
                {{ labelFormat(value[0]) }}
            </dt>
            <dd class="mt-1 text-3xl font-semibold text-gray-900">
                Rp {{ formatCurrency(value[1]) }}
            </dd>
        </div>

    </div>
</template>

<script setup lang="ts">
import { formatCurrency } from '@/utils/formatCurrency';

interface Summary {
    total_revenue: number
    total_service_charge: number
    total_transactions: number
}

const props = defineProps<{
    summary: Summary
}>()

function labelFormat(text: string) {
    return text.replace('_', ' ').toLowerCase()
}

</script>