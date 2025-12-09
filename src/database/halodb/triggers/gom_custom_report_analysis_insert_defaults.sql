create or replace editionable trigger halodb.gom_custom_report_analysis_insert_defaults before
    insert on halodb.gom_custom_report_analysis
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_custom_report_analysis_seq.nextval;
    end if;

    if :new.entity_id is null then
        :new.entity_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            0
        );
    end if;

    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;

    if :new.created_by is null then
        :new.created_by := v('APP_USER');
    end if;

    if :new.last_modified_date is null then
        :new.last_modified_date := current_timestamp;
    end if;

    if :new.last_modified_by is null then
        :new.last_modified_by := v('APP_USER');
    end if;

end;
/

alter trigger halodb.gom_custom_report_analysis_insert_defaults enable;


-- sqlcl_snapshot {"hash":"3265f0575650774354da615b50dd1238d59f7a21","type":"TRIGGER","name":"GOM_CUSTOM_REPORT_ANALYSIS_INSERT_DEFAULTS","schemaName":"HALODB","sxml":""}