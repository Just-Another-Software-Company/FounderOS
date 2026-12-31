package connections

import (
	"context"
	"os"

	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/rhl/businessos-backend/internal/founderos/platform"
	"github.com/rhl/businessos-backend/internal/integrations/providers"
)

// Boot is the server-start work (founderos.Boot calls it): the bring-up
// steps, and the check job on upstream's scheduler.
func Boot(ctx context.Context, d *platform.Deps, pool *pgxpool.Pool) {
	// Upstream's OAuth provider registry (google, microsoft, ...). The
	// connections OAuth flow looks providers up through integrations.Get;
	// nothing else in the FounderOS server calls InitializeProviders.
	providers.InitializeProviders(pool)
	RegisterSteps(d)
	if err := EnsureSchedule(ctx, pool, os.Getenv); err != nil {
		d.Log.Warn("founderos: could not schedule "+JobType, "err", err)
	}
}
