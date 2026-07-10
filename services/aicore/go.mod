module github.com/linming7277/AdsPilot/services/aicore

go 1.25.1

require (
	github.com/go-chi/chi/v5 v5.2.3
	github.com/linming7277/AdsPilot/pkg/errorreporting v0.0.0-00010101000000-000000000000
	github.com/linming7277/AdsPilot/pkg/errors v0.0.0-00010101000000-000000000000
	github.com/linming7277/AdsPilot/pkg/middleware v0.0.0-00010101000000-000000000000
	github.com/linming7277/AdsPilot/pkg/telemetry v0.0.0-00010101000000-000000000000
)

// 本地 pkg 模块的 replace(覆盖传递依赖;replace 不传递,故列全,多余的无害)。
// 首次构建前在仓库根执行:  go work sync && go build ./...
// go work sync 会依据 workspace 自动补全本文件的 indirect require 列表。
replace github.com/linming7277/AdsPilot/pkg/apierrors => ../../pkg/apierrors

replace github.com/linming7277/AdsPilot/pkg/cache => ../../pkg/cache

replace github.com/linming7277/AdsPilot/pkg/circuitbreaker => ../../pkg/circuitbreaker

replace github.com/linming7277/AdsPilot/pkg/config => ../../pkg/config

replace github.com/linming7277/AdsPilot/pkg/database => ../../pkg/database

replace github.com/linming7277/AdsPilot/pkg/dburl => ../../pkg/dburl

replace github.com/linming7277/AdsPilot/pkg/errorreporting => ../../pkg/errorreporting

replace github.com/linming7277/AdsPilot/pkg/errors => ../../pkg/errors

replace github.com/linming7277/AdsPilot/pkg/events => ../../pkg/events

replace github.com/linming7277/AdsPilot/pkg/eventstore => ../../pkg/eventstore

replace github.com/linming7277/AdsPilot/pkg/http => ../../pkg/http

replace github.com/linming7277/AdsPilot/pkg/httpclient => ../../pkg/httpclient

replace github.com/linming7277/AdsPilot/pkg/idempotency => ../../pkg/idempotency

replace github.com/linming7277/AdsPilot/pkg/logger => ../../pkg/logger

replace github.com/linming7277/AdsPilot/pkg/middleware => ../../pkg/middleware

replace github.com/linming7277/AdsPilot/pkg/noop => ../../pkg/noop

replace github.com/linming7277/AdsPilot/pkg/pagination => ../../pkg/pagination

replace github.com/linming7277/AdsPilot/pkg/serviceclient => ../../pkg/serviceclient

replace github.com/linming7277/AdsPilot/pkg/supabaseauth => ../../pkg/supabaseauth

replace github.com/linming7277/AdsPilot/pkg/telemetry => ../../pkg/telemetry

replace github.com/linming7277/AdsPilot/pkg/dbadmin => ../../pkg/dbadmin

replace github.com/linming7277/AdsPilot/pkg/metrics => ../../pkg/metrics

replace github.com/linming7277/AdsPilot/pkg/ratelimitredis => ../../pkg/ratelimitredis

replace github.com/linming7277/AdsPilot/pkg/redislock => ../../pkg/redislock

replace github.com/linming7277/AdsPilot/pkg/testutil => ../../pkg/testutil
