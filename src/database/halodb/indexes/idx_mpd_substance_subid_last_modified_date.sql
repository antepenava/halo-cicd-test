create index halodb.idx_mpd_substance_subid_last_modified_date on
    halodb.mpd_substance_subid (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"b47ce61a82857aecce9602f47f2495d4bcd15ea0","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}