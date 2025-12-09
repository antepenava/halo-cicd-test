-- liquibase formatted sql
-- changeset HALODB:1764329637793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_psr_batch_psr_approval_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_psr_batch_psr_approval_fk.sql:null:2312ca4639427ca1f0f20a34b82a266fb43f7ea7:create

alter table halodb.psr_batch
    add constraint ref_psr_batch_psr_approval_fk
        foreign key ( psr_approval_id )
            references halodb.psr_approval ( psr_approval_id )
        enable;

