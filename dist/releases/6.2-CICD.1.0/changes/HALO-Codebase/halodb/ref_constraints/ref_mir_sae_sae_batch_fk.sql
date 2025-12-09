-- liquibase formatted sql
-- changeset HALODB:1764329635744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_sae_sae_batch_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_sae_sae_batch_fk.sql:null:a47db3171637728434a7d4b6ef7923d86f92ce2e:create

alter table halodb.mir_sae
    add constraint ref_mir_sae_sae_batch_fk
        foreign key ( sae_batch_id )
            references halodb.sae_batch ( sae_batch_id )
        enable;

