create or replace editionable trigger halodb.gom_custom_report_analysis_update_defaults before
    update on halodb.gom_custom_report_analysis
    for each row
begin
    if :new.last_modified_date is null then
        :new.last_modified_date := current_timestamp;
    end if;

    if :new.last_modified_by is null then
        :new.last_modified_by := v('APP_USER');
    end if;

end;
/

alter trigger halodb.gom_custom_report_analysis_update_defaults enable;


-- sqlcl_snapshot {"hash":"f4731143fc9730958d8d1cbcf579faf05f1e24c8","type":"TRIGGER","name":"GOM_CUSTOM_REPORT_ANALYSIS_UPDATE_DEFAULTS","schemaName":"HALODB","sxml":""}