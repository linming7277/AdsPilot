module github.com/linming7277/AdsPilot/pkg/cache

go 1.25.1

require (
	github.com/go-redis/redis/v8 v8.11.5
	github.com/redis/go-redis/v9 v9.14.0
)

require (
	github.com/cespare/xxhash/v2 v2.3.0 // indirect
	github.com/dgryski/go-rendezvous v0.0.0-20200823014737-9f7001d12a5f // indirect
	github.com/fsnotify/fsnotify v1.9.0 // indirect
	golang.org/x/net v0.44.0 // indirect
	golang.org/x/sys v0.36.0 // indirect
)

replace github.com/linming7277/AdsPilot/pkg/apierrors => ../../pkg/apierrors

replace github.com/linming7277/AdsPilot/pkg/circuitbreaker => ../../pkg/circuitbreaker

replace github.com/linming7277/AdsPilot/pkg/config => ../../pkg/config

replace github.com/linming7277/AdsPilot/pkg/database => ../../pkg/database

replace github.com/linming7277/AdsPilot/pkg/dbadmin => ../../pkg/dbadmin

replace github.com/linming7277/AdsPilot/pkg/dburl => ../../pkg/dburl

replace github.com/linming7277/AdsPilot/pkg/errorreporting => ../../pkg/errorreporting

replace github.com/linming7277/AdsPilot/pkg/errors => ../../pkg/errors

replace github.com/linming7277/AdsPilot/pkg/events => ../../pkg/events

replace github.com/linming7277/AdsPilot/pkg/eventstore => ../../pkg/eventstore

replace github.com/linming7277/AdsPilot/pkg/http => ../../pkg/http

replace github.com/linming7277/AdsPilot/pkg/httpclient => ../../pkg/httpclient

replace github.com/linming7277/AdsPilot/pkg/idempotency => ../../pkg/idempotency

replace github.com/linming7277/AdsPilot/pkg/logger => ../../pkg/logger

replace github.com/linming7277/AdsPilot/pkg/metrics => ../../pkg/metrics

replace github.com/linming7277/AdsPilot/pkg/middleware => ../../pkg/middleware

replace github.com/linming7277/AdsPilot/pkg/noop => ../../pkg/noop

replace github.com/linming7277/AdsPilot/pkg/pagination => ../../pkg/pagination

replace github.com/linming7277/AdsPilot/pkg/ratelimitredis => ../../pkg/ratelimitredis

replace github.com/linming7277/AdsPilot/pkg/redislock => ../../pkg/redislock

replace github.com/linming7277/AdsPilot/pkg/serviceclient => ../../pkg/serviceclient

replace github.com/linming7277/AdsPilot/pkg/supabaseauth => ../../pkg/supabaseauth

replace github.com/linming7277/AdsPilot/pkg/telemetry => ../../pkg/telemetry

replace github.com/linming7277/AdsPilot/pkg/testutil => ../../pkg/testutil
