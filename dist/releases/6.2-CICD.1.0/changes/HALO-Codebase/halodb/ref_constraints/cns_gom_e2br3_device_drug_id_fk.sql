-- liquibase formatted sql
-- changeset HALODB:1764329630068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\cns_gom_e2br3_device_drug_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/cns_gom_e2br3_device_drug_id_fk.sql:null:1f8384810bcd95bf3d44aeb648da0a86161fbbda:create

alter table halodb.gom_e2br3_g_k_device
    add constraint cns_gom_e2br3_device_drug_id_fk
        foreign key ( gom_e2br3_g_k_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

