#define COAKKA_MANAGED_BUFFERED_ONLY 1
#ifndef COAKKA_HTTP_MANAGED_HOST_H
#define COAKKA_HTTP_MANAGED_HOST_H

#include "coakka/http/host.h"

#if defined(_WIN32)
#if defined(COAKKA_HTTP_MANAGED_BUILD)
#define COAKKA_MANAGED_API __declspec(dllexport)
#else
#define COAKKA_MANAGED_API __declspec(dllimport)
#endif
#else
#define COAKKA_MANAGED_API __attribute__((visibility("default")))
#endif

/* Private language bridge. The connector owns its readers and serializes
 * destruction with them. Core owns transport state and event leases. */
typedef struct coakka_managed_host coakka_managed_host;

typedef struct coakka_managed_event {
  coakka_http_host_exchange_t exchange;
  uint32_t kind;
  coakka_http_host_bytes_t method;
  coakka_http_host_bytes_t target;
  coakka_http_host_bytes_t body;
  uint64_t sequence;
  uint64_t binding_id;
  uint32_t stream_trailers;
} coakka_managed_event;

/* Connector descriptors contain only synchronously borrowed values. Core owns
 * semantic validation and the accepted configuration. */
typedef struct coakka_managed_listener {
  uint16_t port;
  uint32_t protocol;
  uint32_t security;
  uint32_t multi_protocol;
  uint64_t credential_generation;
  coakka_http_host_bytes_t address;
  coakka_http_host_bytes_t credential_id;
  coakka_http_host_bytes_t certificate;
  coakka_http_host_bytes_t key;
  coakka_http_host_bytes_t trust_roots;
  uint32_t monitor_collection, monitor_categories;
} coakka_managed_listener;

typedef struct coakka_managed_monitor {
  uint64_t generation, sequence, admitted_requests, completed, failed, cancelled;
  uint8_t collecting, stale, partial;
} coakka_managed_monitor;

typedef struct coakka_managed_route {
  uint64_t route_id;
  uint64_t binding_id;
  coakka_http_host_bytes_t method;
  coakka_http_host_bytes_t pattern;
  uint64_t max_body_bytes;
  uint8_t body_policy;
  uint8_t accept_absent;
  uint8_t accept_other;
  uint8_t accept_form;
  uint8_t accept_multipart;
  uint8_t stream_request;
  uint8_t websocket;
} coakka_managed_route;

typedef struct coakka_managed_socket_event {
  coakka_http_host_websocket_t session;
  coakka_http_host_exchange_t origin;
  coakka_http_host_bytes_t data;
  uint32_t kind, close_code;
} coakka_managed_socket_event;

typedef struct coakka_managed_static_mount {
  coakka_http_host_bytes_t url_prefix, root, index, fallback, cache_control;
  uint8_t include_dotfiles;
} coakka_managed_static_mount;

typedef struct coakka_managed_file_authority {
  uint64_t id, max_file_bytes;
  coakka_http_host_bytes_t root;
  uint32_t max_active_files;
} coakka_managed_file_authority;

typedef struct coakka_managed_outbound_config {
  const coakka_http_host_outbound_target_t *targets;
  uint32_t target_count;
  const coakka_http_host_outbound_trust_t *trusts;
  uint32_t trust_count;
  const coakka_http_host_outbound_identity_t *identities;
  uint32_t identity_count;
} coakka_managed_outbound_config;

typedef struct coakka_managed_outbound_result {
  coakka_http_host_outbound_call_t call;
  coakka_http_host_bytes_t logical_target, node_id, body, diagnostic;
  uint64_t target_generation;
  uint32_t reason, phase, retry, certainty, header_count;
  int32_t provider_code;
  uint16_t response_status;
} coakka_managed_outbound_result;

typedef struct coakka_managed_metadata {
  coakka_http_host_bytes_t scheme;
  coakka_http_host_bytes_t authority;
  uint64_t route_id;
  uint64_t route_generation;
  uint64_t binding_revision;
  uint32_t headers;
  uint32_t path_parameters;
  uint32_t query_parameters;
  uint32_t trailers;
  uint32_t body_delivery;
} coakka_managed_metadata;

typedef enum coakka_managed_field_kind {
  COAKKA_MANAGED_HEADER = 0,
  COAKKA_MANAGED_PATH_PARAMETER = 1,
  COAKKA_MANAGED_QUERY_PARAMETER = 2,
  COAKKA_MANAGED_TRAILER = 3,
  COAKKA_MANAGED_STREAM_TRAILER = 4,
} coakka_managed_field_kind;

COAKKA_MANAGED_API int32_t coakka_managed_create_buffered(
    const coakka_managed_listener *listener, const coakka_managed_route *routes,
    uint32_t count, coakka_managed_host **out, uint32_t *failed_route);
COAKKA_MANAGED_API int32_t coakka_managed_create_with_files(
    const coakka_managed_listener *listener, const coakka_managed_route *routes,
    uint32_t count, const coakka_managed_static_mount *mounts,
    uint32_t mount_count, const coakka_managed_file_authority *authorities,
    uint32_t authority_count, coakka_managed_host **out, uint32_t *failed_route);
COAKKA_MANAGED_API int32_t coakka_managed_create_configured(
    const coakka_managed_listener *listener, const coakka_managed_route *routes,
    uint32_t count, const coakka_managed_static_mount *mounts,
    uint32_t mount_count, const coakka_managed_file_authority *authorities,
    uint32_t authority_count, const coakka_managed_outbound_config *outbound,
    coakka_managed_host **out, uint32_t *failed_route);

/* Private scalar projection for C#. The argument is borrowed only during
 * creation. Zero requests Core defaults. A read returns accepted values. */
typedef struct coakka_managed_limits {
  uint32_t max_routes;
  uint32_t max_total_segments;
  uint32_t max_route_bytes;
  uint64_t max_total_route_metadata_bytes;
  uint32_t max_captures_per_route;
  uint32_t activation_history_capacity;
  uint32_t route_control_capacity;
  uint32_t route_control_history_capacity;
  uint32_t route_control_max_commands_per_turn;
  uint32_t deadline_tick_ms;
  uint32_t connection_timeout_batch_size;
  uint32_t request_notification_profile;
  uint32_t terminal_notification_profile;
  uint64_t event_loop_cpu_mask;
  uint32_t max_connections;
  uint32_t max_active_requests;
  uint32_t request_queue_capacity;
  uint32_t completion_queue_capacity;
  uint32_t completion_batch_size;
  uint32_t terminal_queue_capacity;
  uint32_t max_header_count;
  uint32_t max_header_bytes;
  uint32_t request_stream_chunk_slots;
  uint32_t request_stream_max_retained_items;
  uint32_t response_stream_chunk_slots;
  uint32_t response_stream_max_retained_items;
  uint64_t max_request_body_bytes;
  uint64_t max_response_body_bytes;
  uint64_t keep_alive_timeout_ms;
  uint64_t header_timeout_ms;
  uint64_t body_timeout_ms;
  uint64_t handler_timeout_ms;
  uint64_t idle_timeout_ms;
  uint64_t drain_timeout_ms;
  uint64_t stop_timeout_ms;
  uint64_t response_write_timeout_ms;
  uint64_t request_stream_max_chunk_bytes;
  uint64_t request_stream_max_trailer_bytes;
  uint64_t request_stream_max_retained_bytes;
  uint64_t request_stream_max_total_retained_bytes;
  uint64_t response_stream_max_chunk_bytes;
  uint64_t response_stream_max_trailer_bytes;
  uint64_t response_stream_max_retained_bytes;
  uint64_t response_stream_max_total_retained_bytes;
} coakka_managed_limits;

/* All pointers, including the parallel metadata array, are borrowed only
 * until create returns. Shared listener and route layouts remain unchanged. */
typedef struct coakka_managed_options {
  uint32_t max_total_static_assets, event_capacity, max_events_per_read;
  uint8_t use_io_uring, reserve_websocket, omit_buffered_success_events;
  uint8_t signal_reserved, fixed_latency_buckets;
  const coakka_http_host_compression_t *compression;
  const coakka_http_host_inspection_options_t *inspection;
  const coakka_http_execution_options_t *execution;
  const coakka_http_host_route_api_metadata_t *const *metadata;
} coakka_managed_options;

COAKKA_MANAGED_API int32_t coakka_managed_create_with_options(
    const coakka_managed_listener *listener, const coakka_managed_route *routes,
    uint32_t count, const coakka_managed_static_mount *mounts,
    uint32_t mount_count, const coakka_managed_file_authority *authorities,
    uint32_t authority_count, const coakka_managed_outbound_config *outbound,
    const coakka_managed_limits *limits, const coakka_managed_options *options,
    coakka_managed_host **out, uint32_t *failed_route);
COAKKA_MANAGED_API int32_t
coakka_managed_runtime_inspect(coakka_http_host_runtime_info_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_service_info(
    coakka_managed_host *host, coakka_http_host_service_info_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_service_health(
    coakka_managed_host *host, coakka_http_host_health_t *out);
COAKKA_MANAGED_API int32_t
coakka_managed_probe_liveness(coakka_managed_host *host, uint64_t timeout_ms,
                              coakka_http_host_health_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_monitor_config(
    coakka_managed_host *host, coakka_http_host_monitor_config_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_monitor_details(
    coakka_managed_host *host, coakka_http_host_monitor_snapshot_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_plan_service(
    uint64_t required, uint64_t adapter, coakka_http_host_service_plan_t *out);
COAKKA_MANAGED_API int32_t
coakka_managed_cpu_enter(uint32_t policy, coakka_http_host_cpu_scope_t **scope,
                         coakka_http_host_issue_t *issue);
COAKKA_MANAGED_API int32_t coakka_managed_cpu_leave(
    coakka_http_host_cpu_scope_t **scope, coakka_http_host_issue_t *issue);
COAKKA_MANAGED_API int32_t
coakka_managed_cpu_info(const coakka_http_host_cpu_scope_t *scope,
                        coakka_http_host_cpu_info_t *out);
COAKKA_MANAGED_API uint8_t
coakka_managed_monitor_enabled(coakka_managed_host *host);
COAKKA_MANAGED_API int32_t
coakka_managed_monitor_interrupt(coakka_managed_host *host);
COAKKA_MANAGED_API int32_t
coakka_managed_interrupt_requests(coakka_managed_host *host);
COAKKA_MANAGED_API int32_t
coakka_managed_monitor_wait(coakka_managed_host *host, uint64_t timeout_ms);
COAKKA_MANAGED_API int32_t
coakka_managed_monitor_apply(coakka_managed_host *host, uint64_t expected,
                             const coakka_http_host_monitor_policy_t *policy,
                             coakka_http_host_monitor_apply_outcome_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_monitor_read(
    coakka_managed_host *host, uint64_t after, uint32_t maximum,
    coakka_http_host_monitor_event_t *events, uint32_t capacity,
    coakka_http_host_monitor_page_t *page);
COAKKA_MANAGED_API int32_t coakka_managed_fail(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    uint32_t reason, coakka_http_host_bytes_t detail);
COAKKA_MANAGED_API int32_t coakka_managed_route_snapshot(
    coakka_managed_host *host, coakka_http_host_route_state_t *routes,
    uint32_t capacity, coakka_http_host_route_identity_t *identity);
COAKKA_MANAGED_API int32_t coakka_managed_publish_routes(
    coakka_managed_host *host, uint64_t activation, uint64_t generation,
    uint64_t metadata_generation, uint64_t sequence,
    const coakka_managed_route *routes, uint32_t count,
    const coakka_http_host_route_api_metadata_t *const *metadata,
    coakka_http_host_publication_outcome_t *out);

COAKKA_MANAGED_API int32_t coakka_managed_create_with_limits(
    const coakka_managed_listener *listener, const coakka_managed_route *routes,
    uint32_t count, const coakka_managed_static_mount *mounts,
    uint32_t mount_count, const coakka_managed_file_authority *authorities,
    uint32_t authority_count, const coakka_managed_outbound_config *outbound,
    const coakka_managed_limits *limits, coakka_managed_host **out,
    uint32_t *failed_route);
COAKKA_MANAGED_API int32_t coakka_managed_read_limits(
    const coakka_managed_host *host, coakka_managed_limits *out);

COAKKA_MANAGED_API void coakka_managed_outbound_endpoint_init(
    coakka_http_host_outbound_endpoint_t *endpoint);
COAKKA_MANAGED_API void
coakka_managed_outbound_target_init(coakka_http_host_outbound_target_t *target);
COAKKA_MANAGED_API void
coakka_managed_outbound_trust_init(coakka_http_host_outbound_trust_t *trust);
COAKKA_MANAGED_API void coakka_managed_outbound_identity_init(
    coakka_http_host_outbound_identity_t *identity);
COAKKA_MANAGED_API int32_t coakka_managed_submit_outbound(
    coakka_managed_host *host, uint32_t timeout_ms,
    coakka_http_host_bytes_t logical_target, coakka_http_host_bytes_t method,
    coakka_http_host_bytes_t target, const coakka_http_host_header_t *headers,
    uint32_t header_count, coakka_http_host_bytes_t body,
    coakka_http_host_outbound_call_t *call);
COAKKA_MANAGED_API int32_t coakka_managed_cancel_outbound(
    coakka_managed_host *host, coakka_http_host_outbound_call_t call);
/* Interrupt is permanent for this run. The close owner uses it to join the
 * sole reader before destroy. A taken result borrows spans until release. */
COAKKA_MANAGED_API int32_t
coakka_managed_interrupt_outbound(coakka_managed_host *host);
COAKKA_MANAGED_API int32_t
coakka_managed_take_outbound(coakka_managed_host *host, uint64_t timeout_ms,
                             coakka_managed_outbound_result *out);
COAKKA_MANAGED_API uint8_t
coakka_managed_outbound_header(const coakka_managed_host *host, uint32_t index,
                               coakka_http_host_header_t *out);
COAKKA_MANAGED_API int32_t
coakka_managed_release_outbound(coakka_managed_host *host);

COAKKA_MANAGED_API int32_t coakka_managed_start_with_issue(
    coakka_managed_host *host, coakka_http_host_issue_t *issue);
COAKKA_MANAGED_API int32_t coakka_managed_monitor_snapshot(
    coakka_managed_host *host, coakka_managed_monitor *out);
/* Metadata borrows a REQUEST lease. Indexed spans also support streamed
 * trailers on the separate REQUEST_TRAILERS lease. */
COAKKA_MANAGED_API int32_t coakka_managed_metadata_read(
    const coakka_managed_host *host, coakka_managed_metadata *out);
COAKKA_MANAGED_API int32_t coakka_managed_field_read(
    const coakka_managed_host *host, uint32_t kind, uint32_t index,
    coakka_http_host_bytes_t *name, coakka_http_host_bytes_t *value,
    uint8_t *has_value);
COAKKA_MANAGED_API int32_t coakka_managed_respond_buffered(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    uint32_t status, const uint8_t *body, size_t length,
    const coakka_http_host_header_t *headers, uint32_t header_count);
COAKKA_MANAGED_API int32_t coakka_managed_respond_file(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    uint32_t status, uint64_t authority, coakka_http_host_bytes_t path,
    const coakka_http_host_header_t *headers, uint32_t header_count);
COAKKA_MANAGED_API int32_t coakka_managed_rebind(
    coakka_managed_host *host, uint64_t activation_id, uint64_t route_generation,
    uint64_t route_id, uint64_t binding_revision, uint64_t new_binding_id,
    coakka_http_host_rebind_outcome_t *outcome);

/* Borrow input spans until return. Serialize both calls with start and destroy.
 * An OK reload returns the Core outcome, including an effective snapshot on refusal. */
COAKKA_MANAGED_API int32_t coakka_managed_tls_credentials(
    coakka_managed_host *host, coakka_http_host_tls_credentials_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_reload_tls(
    coakka_managed_host *host, uint32_t security, uint32_t mode,
    uint64_t expected_generation, uint64_t credential_generation,
    coakka_http_host_bytes_t credential_id, coakka_http_host_bytes_t certificate,
    coakka_http_host_bytes_t key, coakka_http_host_bytes_t trust_roots,
    coakka_http_host_tls_reload_outcome_t *out);

/* These calls borrow inputs until return. Core owns accepted response bytes. */
COAKKA_MANAGED_API int32_t coakka_managed_start_response_stream(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    uint32_t status, const coakka_http_host_header_t *headers,
    uint32_t header_count);
COAKKA_MANAGED_API int32_t coakka_managed_write_response_stream(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    const uint8_t *body, size_t length);
COAKKA_MANAGED_API int32_t coakka_managed_finish_response_stream(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    const coakka_http_host_header_t *trailers, uint32_t trailer_count);
COAKKA_MANAGED_API int32_t coakka_managed_start_sse(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    const coakka_http_host_header_t *headers, uint32_t header_count);
COAKKA_MANAGED_API int32_t coakka_managed_write_sse(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    coakka_http_host_bytes_t data, coakka_http_host_bytes_t event_type,
    coakka_http_host_bytes_t id, uint64_t retry_ms, uint8_t has_retry);
COAKKA_MANAGED_API int32_t coakka_managed_accept_websocket(
    coakka_managed_host *, coakka_http_host_exchange_t, coakka_http_host_bytes_t);
COAKKA_MANAGED_API int32_t coakka_managed_take_websocket(
    coakka_managed_host *, uint64_t, coakka_managed_socket_event *);
COAKKA_MANAGED_API int32_t coakka_managed_release_websocket(coakka_managed_host *);
COAKKA_MANAGED_API int32_t coakka_managed_send_websocket(
    coakka_managed_host *, coakka_http_host_websocket_t, uint32_t, coakka_http_host_bytes_t);
COAKKA_MANAGED_API int32_t coakka_managed_close_websocket(
    coakka_managed_host *, coakka_http_host_websocket_t, uint32_t, coakka_http_host_bytes_t);

/* Swift imports enum constants but does not import the Core literal macros. */
enum {
  COAKKA_MANAGED_OK = COAKKA_HTTP_HOST_OK,
  COAKKA_MANAGED_INVALID_ARGUMENT = COAKKA_HTTP_HOST_INVALID_ARGUMENT,
  COAKKA_MANAGED_CLOSED = COAKKA_HTTP_HOST_CLOSED,
  COAKKA_MANAGED_TIMEOUT = COAKKA_HTTP_HOST_TIMEOUT,
  COAKKA_MANAGED_STALE_EXCHANGE = COAKKA_HTTP_HOST_STALE_EXCHANGE,
  COAKKA_MANAGED_UNSUPPORTED = COAKKA_HTTP_HOST_UNSUPPORTED,
  COAKKA_MANAGED_REQUEST = COAKKA_HTTP_HOST_REQUEST,
  COAKKA_MANAGED_REQUEST_DATA = COAKKA_HTTP_HOST_REQUEST_DATA,
  COAKKA_MANAGED_REQUEST_TRAILERS = COAKKA_HTTP_HOST_REQUEST_TRAILERS,
  COAKKA_MANAGED_REQUEST_END = COAKKA_HTTP_HOST_REQUEST_END,
  COAKKA_MANAGED_BODY_INLINE = COAKKA_HTTP_HOST_REQUEST_BODY_INLINE,
  COAKKA_MANAGED_BODY_STREAM = COAKKA_HTTP_HOST_REQUEST_BODY_STREAM,
  COAKKA_MANAGED_CANCELLED = COAKKA_HTTP_HOST_REQUEST_CANCELLED,
  COAKKA_MANAGED_RESPONSE_WRITABLE = COAKKA_HTTP_HOST_RESPONSE_WRITABLE,
  COAKKA_MANAGED_TERMINAL = COAKKA_HTTP_HOST_REQUEST_TERMINAL,
  COAKKA_MANAGED_HTTP_1_1 = COAKKA_HTTP_HOST_MULTI_LISTENER_HTTP_1_1,
  COAKKA_MANAGED_HTTP_2 = COAKKA_HTTP_HOST_MULTI_LISTENER_HTTP_2,
  COAKKA_MANAGED_HTTP_3 = COAKKA_HTTP_HOST_MULTI_LISTENER_HTTP_3,
  COAKKA_MANAGED_DRAIN_PENDING = COAKKA_HTTP_HOST_DRAIN_PENDING,
  COAKKA_MANAGED_DRAIN_COMPLETE = COAKKA_HTTP_HOST_DRAIN_COMPLETE,
  COAKKA_MANAGED_DRAIN_EXPIRED = COAKKA_HTTP_HOST_DRAIN_EXPIRED,
  COAKKA_MANAGED_DRAIN_ABORTED = COAKKA_HTTP_HOST_DRAIN_ABORTED,
};

COAKKA_MANAGED_API uint32_t coakka_managed_abi(void);
#ifndef COAKKA_MANAGED_BUFFERED_ONLY
COAKKA_MANAGED_API int32_t coakka_managed_create(const uint8_t *path,
                                                 size_t length,
                                                 coakka_managed_host **out);
/* These UTF-8 path spans are borrowed only during creation. The V1 profile
 * always uses TLS; certificate errors are propagated from Core. */
COAKKA_MANAGED_API int32_t coakka_managed_create_v1(
    const uint8_t *path, size_t length, const uint8_t *certificate,
    size_t certificate_length, const uint8_t *key, size_t key_length,
    coakka_managed_host **out);
#endif
/* One Core snapshot; outputs are written only on success. */
COAKKA_MANAGED_API int32_t coakka_managed_listener_v1_info(
    const coakka_managed_host *host, coakka_http_host_multi_listener_info_v1_t *out);
COAKKA_MANAGED_API int32_t coakka_managed_listener_v1_state(
    coakka_managed_host *host, uint16_t *port, uint32_t *admitting_protocols);
#ifndef COAKKA_MANAGED_BUFFERED_ONLY
COAKKA_MANAGED_API int32_t coakka_managed_start(coakka_managed_host *host);
#endif

COAKKA_MANAGED_API int32_t coakka_managed_port(coakka_managed_host *host,
                                               uint16_t *port);
/* Read waits are limited to 1000 ms. Borrowed spans remain valid until release.
 * The connector copies them before returning to its caller. Any retained
 * event is also released during close. */
COAKKA_MANAGED_API int32_t coakka_managed_take(coakka_managed_host *host,
                                               uint64_t timeout_ms,
                                               coakka_managed_event *event);
COAKKA_MANAGED_API int32_t coakka_managed_release(coakka_managed_host *host);
#ifndef COAKKA_MANAGED_BUFFERED_ONLY
COAKKA_MANAGED_API int32_t coakka_managed_respond(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    uint32_t status, const uint8_t *body, size_t length);

#endif
COAKKA_MANAGED_API int32_t coakka_managed_cancelled(
    coakka_managed_host *host, coakka_http_host_exchange_t exchange,
    uint8_t *cancelled);
COAKKA_MANAGED_API int32_t
coakka_managed_begin_drain(coakka_managed_host *host);
COAKKA_MANAGED_API int32_t coakka_managed_wait_drained(
    coakka_managed_host *host, uint64_t timeout_ms, uint32_t *state);
COAKKA_MANAGED_API int32_t coakka_managed_stop(coakka_managed_host *host);
COAKKA_MANAGED_API int32_t coakka_managed_close(coakka_managed_host **host);

#endif
