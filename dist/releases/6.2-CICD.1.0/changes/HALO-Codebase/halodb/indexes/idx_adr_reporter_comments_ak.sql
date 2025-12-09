-- liquibase formatted sql
-- changeset HALODB:1764329102100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reporter_comments_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reporter_comments_ak.sql:null:0fb97dcd6e636c904e38b71766b507e5ccbc8d9b:create

create index halodb.idx_adr_reporter_comments_ak on
    halodb.gom_e2br3_h_5_r (
        master_id,
        revision
    );

