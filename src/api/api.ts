import axios from 'axios'

declare global {
  interface Window {
    __API_URL__?: string
  }
}

export const apiBaseUrl = (
  window.__API_URL__?.trim() ||
  import.meta.env.VITE_API_BASE_URL ||
  ''
).replace(/\/+$/, '')

export default axios.create({
  baseURL: apiBaseUrl
})
