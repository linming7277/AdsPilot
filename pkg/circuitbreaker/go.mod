module github.com/linming7277/AdsPilot/pkg/circuitbreaker

go 1.25.1

require (
	github.com/prometheus/client_golang v1.23.2
	github.com/sony/gobreaker/v2 v2.3.0
	github.com/stretchr/testify v1.11.1
)

require (
	github.com/beorn7/perks v1.0.1 // indirect
	github.com/cespare/xxhash/v2 v2.3.0 // indirect
	github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc // indirect
	github.com/kr/text v0.2.0 // indirect
	github.com/kylelemons/godebug v1.1.0 // indirect
	github.com/munnerz/goautoneg v0.0.0-20191010083416-a7dc8b61c822 // indirect
	github.com/pmezard/go-difflib v1.0.1-0.20181226105442-5d4384ee4fb2 // indirect
	github.com/prometheus/client_model v0.6.2 // indirect
	github.com/prometheus/common v0.66.1 // indirect
	github.com/prometheus/procfs v0.16.1 // indirect
	github.com/rogpeppe/go-internal v1.13.1 // indirect
	go.yaml.in/yaml/v2 v2.4.2 // indirect
	golang.org/x/sys v0.36.0 // indirect
	google.golang.org/protobuf v1.36.9 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
)

replace github.com/linming7277/AdsPilot/pkg/apierrors => ../../pkg/apierrors

replace github.com/linming7277/AdsPilot/pkg/cache => ../../pkg/cache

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
