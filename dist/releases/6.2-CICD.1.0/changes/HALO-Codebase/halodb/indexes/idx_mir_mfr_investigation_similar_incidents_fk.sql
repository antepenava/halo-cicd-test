-- liquibase formatted sql
-- changeset HALODB:1764329211683 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_similar_incidents_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_similar_incidents_fk.sql:null:5925bda2d2854217eb1595fc06b62baec6d1d7be:create

create index halodb.idx_mir_mfr_investigation_similar_incidents_fk on
    halodb.mir_mfr_investigation (
        mir_similar_incidents_id
    );

