export default function imgLink(link) {
  return `${process.env.NEXT_PUBLIC_STORAGE_URL}/${link.startsWith('/') ? link.substring(1) : link}`
}
