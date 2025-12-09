create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_ing_last_modified before
    insert or update on halodb.mpd_sci_ing_grp_ing
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_ing_last_modified enable;


-- sqlcl_snapshot {"hash":"2d1df66d241a8647c162a3dd3ea3d3a4421b8259","type":"TRIGGER","name":"TRG_MPD_SCI_ING_GRP_ING_LAST_MODIFIED","schemaName":"HALODB","sxml":""}