module github.com/linming7277/AdsPilot/pkg/database

go 1.25

require (
	github.com/jackc/pgx/v5 v5.7.6
	github.com/lib/pq v1.10.9
)

require (
	github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc // indirect
	github.com/jackc/pgpassfile v1.0.0 // indirect
	github.com/jackc/pgservicefile v0.0.0-20240606120523-5a60cdf6a761 // indirect
	github.com/jackc/puddle/v2 v2.2.2 // indirect
	github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2 // indirect
	github.com/stretchr/testify v1.11.1 // indirect
	golang.org/x/crypto v0.42.0 // indirect
	golang.org/x/sync v0.17.0 // indirect
	golang.org/x/text v0.29.0 // indirect
)

replace github.com/linming7277/AdsPilot/pkg/apierrors => ../../pkg/apierrors

replace github.com/linming7277/AdsPilot/pkg/cache => ../../pkg/cache

replace github.com/linming7277/AdsPilot/pkg/circuitbreaker => ../../pkg/circuitbreaker

replace github.com/linming7277/AdsPilot/pkg/config => ../../pkg/config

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
