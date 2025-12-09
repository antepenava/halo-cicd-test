create index halodb.idx_mpd_substance_name_misspelling_last_modified_date on
    halodb.mpd_substance_name_misspelling (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"dcd8eaff80fc6562a364a15d62620ad77786b118","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}