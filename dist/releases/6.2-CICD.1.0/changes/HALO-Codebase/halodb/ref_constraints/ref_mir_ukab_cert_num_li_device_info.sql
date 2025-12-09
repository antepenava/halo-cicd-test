-- liquibase formatted sql
-- changeset HALODB:1764329636133 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_ukab_cert_num_li_device_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_ukab_cert_num_li_device_info.sql:null:3e0678a17e29e1549a7793306c09bfbc47bafb07:create

alter table halodb.mir_dev_ukab_id_num
    add constraint ref_mir_ukab_cert_num_li_device_info
        foreign key ( mir_device_info_id )
            references halodb.mir_device_info ( mir_device_info_id )
        enable;

