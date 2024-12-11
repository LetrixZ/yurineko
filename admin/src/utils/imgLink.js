export default function imgLink(link) {
  return `${process.env.REACT_APP_STORAGE_URL}/${link?.startsWith("/") ? link.substring(1) : link}`;
}
