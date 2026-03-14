import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    apiKey: String,
    lat: Number,
    lng: Number,
    name: String,
    centerLat: Number,
    centerLng: Number
  }

  static targets = ["mapContainer", "distanceMiles", "travelTime"]

  connect() {
    if (!this.apiKeyValue || !this.hasMapContainerTarget) return
    const lat = this.latValue
    const lng = this.lngValue
    if (lat == null || lng == null || isNaN(lat) || isNaN(lng)) return

    if (window.google?.maps) {
      this.initMap()
      return
    }

    const controller = this
    window.__clioMonumentMapCallback = function () {
      controller.initMap()
    }
    const script = document.createElement("script")
    script.src = `https://maps.googleapis.com/maps/api/js?key=${encodeURIComponent(this.apiKeyValue)}&callback=__clioMonumentMapCallback`
    script.async = true
    script.defer = true
    document.head.appendChild(script)
  }

  initMap() {
    if (!window.google?.maps || !this.hasMapContainerTarget) return

    const lat = this.latValue
    const lng = this.lngValue
    const center = new google.maps.LatLng(lat, lng)
    const mapEl = this.mapContainerTarget

    const map = new google.maps.Map(mapEl, {
      center,
      zoom: 15,
      mapTypeControl: true,
      streetViewControl: false,
      fullscreenControl: true,
      zoomControl: true
    })

    new google.maps.Marker({
      position: center,
      map,
      title: this.nameValue || "Monument"
    })

    const centerLat = this.centerLatValue
    const centerLng = this.centerLngValue
    if (Number.isFinite(centerLat) && Number.isFinite(centerLng) && (centerLat !== 0 || centerLng !== 0)) {
      this.requestDirections(centerLat, centerLng, lat, lng)
    }
  }

  requestDirections(originLat, originLng, destLat, destLng) {
    const origin = new google.maps.LatLng(originLat, originLng)
    const destination = new google.maps.LatLng(destLat, destLng)
    const service = new google.maps.DirectionsService()

    const request = {
      origin,
      destination,
      travelMode: google.maps.TravelMode.DRIVING
    }

    service.route(request, (result, status) => {
      if (status !== google.maps.DirectionsStatus.OK) {
        this.setDistanceTime(null, null)
        return
      }
      const route = result.routes[0].legs[0]
      const distanceMeters = route.distance.value
      const drivingSeconds = route.duration.value
      const miles = distanceMeters / 1609.344
      const drivingMinutes = Math.round(drivingSeconds / 60)

      const walkingRequest = {
        origin,
        destination,
        travelMode: google.maps.TravelMode.WALKING
      }
      service.route(walkingRequest, (walkResult, walkStatus) => {
        let travelText = `${drivingMinutes} min driving`
        if (walkStatus === google.maps.DirectionsStatus.OK && walkResult.routes[0].legs[0]) {
          const walkMinutes = Math.round(walkResult.routes[0].legs[0].duration.value / 60)
          if (walkMinutes <= 20) {
            travelText = `${walkMinutes} min walking`
          }
        }
        this.setDistanceTime(miles, travelText)
      })
    })
  }

  setDistanceTime(miles, travelText) {
    if (this.hasDistanceMilesTarget) {
      this.distanceMilesTarget.textContent = miles != null ? miles.toFixed(2) : "—"
    }
    if (this.hasTravelTimeTarget) {
      this.travelTimeTarget.textContent = travelText != null ? travelText : "—"
    }
  }
}
