-- liquibase formatted sql
-- changeset HALODB:1764329235675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_delete_log_session_id.sql:null:65ccfd59db14ccc8133aeeb7a259f6e399565da1:create

create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_session_id on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        session_id
    );

