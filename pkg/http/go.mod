module github.com/linming7277/AdsPilot/pkg/http

go 1.25

require (
	github.com/linming7277/AdsPilot/pkg/httpclient v0.0.0-00010101000000-000000000000
	github.com/linming7277/AdsPilot/pkg/idempotency v0.0.0-00010101000000-000000000000
)

replace github.com/linming7277/AdsPilot/pkg/idempotency => ../idempotency

replace github.com/linming7277/AdsPilot/pkg/httpclient => ../../pkg/httpclient

replace github.com/linming7277/AdsPilot/pkg/apierrors => ../../pkg/apierrors

replace github.com/linming7277/AdsPilot/pkg/cache => ../../pkg/cache

replace github.com/linming7277/AdsPilot/pkg/circuitbreaker => ../../pkg/circuitbreaker

replace github.com/linming7277/AdsPilot/pkg/config => ../../pkg/config

replace github.com/linming7277/AdsPilot/pkg/database => ../../pkg/database

replace github.com/linming7277/AdsPilot/pkg/dbadmin => ../../pkg/dbadmin

replace github.com/linming7277/AdsPilot/pkg/dburl => ../../pkg/dburl

replace github.com/linming7277/AdsPilot/pkg/errorreporting => ../../pkg/errorreporting

replace github.com/linming7277/AdsPilot/pkg/errors => ../../pkg/errors

replace github.com/linming7277/AdsPilot/pkg/events => ../../pkg/events

replace github.com/linming7277/AdsPilot/pkg/eventstore => ../../pkg/eventstore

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
