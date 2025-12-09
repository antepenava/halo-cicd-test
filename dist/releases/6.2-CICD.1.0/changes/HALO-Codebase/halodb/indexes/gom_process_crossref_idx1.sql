-- liquibase formatted sql
-- changeset HALODB:1764329097635 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_crossref_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_crossref_idx1.sql:null:ff5d0462376b991c7e399c948940f3d811b1ec98:create

create index halodb.gom_process_crossref_idx1 on
    halodb.gom_process_crossref (
        master_id,
        master_revision,
        page_id
    );

