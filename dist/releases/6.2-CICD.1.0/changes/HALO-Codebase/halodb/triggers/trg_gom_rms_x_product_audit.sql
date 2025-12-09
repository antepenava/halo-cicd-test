-- liquibase formatted sql
-- changeset HALODB:1764329815581 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_product_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_product_audit.sql:null:060d7a0da21ecd8573b3ab01521b9552b7e34639:create

create or replace editionable trigger halodb.trg_gom_rms_x_product_audit after
    insert or update or delete on halodb.gom_rms_x_product
    for each row
declare
    record_version  number;
    l_revision_only number;
    l_temp          varchar2(4000 char);
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.rxp_rmsid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.rxp_rmsid);
        if nvl(:old.rxp_rmsid,
               '-1') <> :new.rxp_rmsid then
            begin
                select
                    product
                into l_temp
                from
                    halo.view_products
                where
                    product_id = :new.rxp_productid;

            exception
                when others then
                    null;
            end;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RMS - Product',
                l_temp || ' [LOOKUP]',
                :new.rxp_rmsid,
                record_version
            );

        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.rxp_rmsid);
        begin
            select
                product
            into l_temp
            from
                halo.view_products
            where
                product_id = :old.rxp_productid;

        exception
            when others then
                null;
        end;

        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'RMS - Product',
            l_temp || ' [LOOKUP] [DELETED]',
            :old.rxp_rmsid,
            record_version
        );

        null;
    end if;

end;
/

alter trigger halodb.trg_gom_rms_x_product_audit enable;

