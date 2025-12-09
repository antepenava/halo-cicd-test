-- liquibase formatted sql
-- changeset HALODB:1764329136654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_link_gom_rca_capa_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_link_gom_rca_capa_fk.sql:null:a6a62ab484f055aa943a5805213b02c09fcf9ff1:create

create index halodb.idx_gom_process_master_link_gom_rca_capa_fk on
    halodb.gom_rca_capa (
        master_id,
        revision
    );

