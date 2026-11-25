public
handleRequest: request
	"The path segments of the URL are Strings"

	(request method = #GET
		and: [
			request uri firstPathSegment = 'sunit'
				and: [
					request uri pathSegments size > 1 ] ])
		ifTrue: [
			^ self handleGetRequest: request ].
	^ ZnResponse notFound: request uri