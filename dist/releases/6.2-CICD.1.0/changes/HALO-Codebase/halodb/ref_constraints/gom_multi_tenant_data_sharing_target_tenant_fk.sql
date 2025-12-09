-- liquibase formatted sql
-- changeset HALODB:1764329631652 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_multi_tenant_data_sharing_target_tenant_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_multi_tenant_data_sharing_target_tenant_fk.sql:null:c6cb3a3aed4d278771fff9e21b30509e2b857fc4:create

alter table halodb.gom_multi_tenant_data_sharing
    add constraint gom_multi_tenant_data_sharing_target_tenant_fk
        foreign key ( target_tenant_id )
            references halodb.gom_tenants ( id )
        enable;

