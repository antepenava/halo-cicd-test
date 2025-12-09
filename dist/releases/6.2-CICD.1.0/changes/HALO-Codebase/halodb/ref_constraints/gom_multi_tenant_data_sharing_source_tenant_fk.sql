-- liquibase formatted sql
-- changeset HALODB:1764329631594 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_multi_tenant_data_sharing_source_tenant_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_multi_tenant_data_sharing_source_tenant_fk.sql:null:a32481251af8072563822ca336c3d28b31b91396:create

alter table halodb.gom_multi_tenant_data_sharing
    add constraint gom_multi_tenant_data_sharing_source_tenant_fk
        foreign key ( source_tenant_id )
            references halodb.gom_tenants ( id )
        enable;

