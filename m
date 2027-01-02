Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1B2606A683
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yT22cIvR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga81/rBq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZSl3OyTxmPbXHwQBzTHQf3Ua5VOWFqzX/LC/IO67EkA=; b=yT22cIvRQ3N5M8BkQLVs2UpiHV
	vuWD60ynSrKdV38bXG6qdMbQMlO26hJN71+rdk5oUM83VFOiIfmke3I2XGU1Z9vQqLDYAVhC/yg9r
	fIng8wyUBVuWp1Ygj0zpAkloaetvqlldyGEFTNRJl6Ffa3vsZCAxaii5u/NB/VFvKTtpfguUV6p5y
	hJ5wRb4mqeoT8kCia8VG2DnA73JqAzZlutOGCEylV2k4Ozddf73cvDgQ58vgz/OTiDKNHsow0TDHc
	E6Z7+VkgcZMr7d/yThEt0vXw5BHmZ90aBbAW0gXNMPAruvK11dbQJbRviQIk5VH/qvrmhaxhO79Ir
	59K3OXHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnW-00000002IX2-3Ait;
	Sat, 02 Jan 2027 09:53:14 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnU-00000002IWE-04vl
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:13 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso40586995e9.3
        for <linux-phy@lists.infradead.org>; Sat, 02 Jan 2027 01:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883590; x=1799488390; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
        b=ga81/rBqOJc5DHKi5a9ZG05eZo3iwotIE69xCbVAVqgiNSeGtOeV2JyTU5rwikAIpZ
         S75hBT8sb714PzNg/yLX1XY+VR6Xs9b68UK1HV0sao+LNs1yU0uK9DJOaGeX9dd5f4LT
         U+VMsMhIGSFX5XnOfIfZvkPgOzpuKtt4O6oZdnpHMyrjiLAqSEpu8IzkqEZUuMHkMHLy
         ZOO29SfhGg5ULeNsOGyuWifAEh7pocOOWtY8tH7lLji5MRGDEkiUaA72JNX3Au0kBR4+
         PUVjtdQPLeEnp9g0EpfSJMl+4S1oPl3uXCeq+YjcSAA8wBLzRafQvJlUaMCjGop5ABY2
         wSxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883590; x=1799488390;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
        b=WgWtuHxndJQdgtH15P6axd/w4CI+UxTqoDEImPL+dcMqdG7nIl03LshJTTvMHVGl5y
         c6kyOTQPm8BsPcV/puU1olP73F4fqNmDJlWj8u5/HbJM9GkTmMurfOlWnz65fTgzythS
         PJziiAK/RbZsQb3s1f5uRStrQzkvofdtbbY4cA3WMn0wtgnSftEvNWToUmuY37D6owXZ
         jmaS2lsylplPc4YSu5ePhU8R+LI3C1U1pWeouCCK2XiKTfePe/x716Nk17fgtT55z0x1
         rB+5Lr6kBsWqfRwYdpYTVskdMgUXOHIP+y36lfYnudMf/wSLwsMWus5HJ0nnjj5l4fLl
         5fhw==
X-Forwarded-Encrypted: i=1; AL+hErF8og0EczOQsAt2bi/RqUOOt4zFSsbSXdHfVh63Rv3puSMIkO6Y++JxXq3X906cD+RSzGfAeKAmP5I=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnJWhYLJBNm9jN1kNDkM4GQTOxQMy/Pu7wP2sXF26Xxav+P6Sz
	T7B7zyImRu3bYdZQJTtCTCxNvwpBr4a5cGWfB9iRTheEQ4KgVlGymcmp
X-Gm-Gg: AZFdTZcaCfRkWnca5s5OYDLhhxln9t18Jknulgtq3aZa0efx5zsGdK9OSefUhcsNmio
	tipUE+Q+B+b0FaFsSz/4NgPhPHUXaOSI43A62OfU34eKVfAetib25cdHqyOsl6+EpKiEKhE+Iqt
	lbP7V9vDfjj5UbeSAflRIoBpmsQmABO4uDl057uGLj7aBMdCcYydLQmvOmdCWB0Iws/7gS6sRRs
	NLfv/nQuIiYUkFk0z0EMRX5jxpEVw7MCv3XcYETmkeHNZ9g87fZy4Jsfl2g26My85TbvAqD0giJ
	niLPNUTXwjUvEzAaDeYXhvLZsa6X6FkPWw3sJzrmS4VYH5o0KcbUYwgWBc3frTDyDXyN4kBokWx
	v0u6QJl8Xroooll61Riu+0eKBaqlZkQQe+vbHfL5dYiK40FJ8jinpSGTbEB8+c1Qp4uLmhP8VC+
	B9C58JU6XkWV0ZWlISBUAb6bM71lT1KTO6UqCOVba25Z7knu91Sl8dUWDAJN14WXXthYw94wq7x
	MujQ/6LonZPIakTB8YFM3Gv3U36ZBPJD7XHR7mGPUNRmix2uwMp6yxyTpDwg2v8aCQbIJc7OqFp
	nigT50GK7s/9P1Dwy8DNuGjRkhz8ymXjQYDjivlYuVjx/ivAv/ZOEev2DU8N
X-Received: by 2002:a05:600c:3111:b0:4bf:4458:fe7f with SMTP id 5b1f17b1804b1-4bf4459027dmr147348145e9.3.1798883589554;
        Sat, 02 Jan 2027 01:53:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v3 0/6] ZTE zx297520v3 USB support
Date: Sat, 02 Jan 2027 12:51:26 +0300
Message-Id: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw7CIBREf6VhLQYuxT5W/odxAXi1GNsq0KZq+
 u8iNepykjln5kk8Ooue1NmTOBytt30Xg1hlxDSqOyG1h5gJMNhwzgv6mKAavKZGqIopLSshcxL
 bV4dHOyXTbr9kP+gzmvDGPw2HtyFOhKVGtPJITd+2NtRZh1OgaQY4J29FY33o3T19G3kilhvAv
 jdGThnVLBcCZImS6+2pVfayjtbkGOHHAcCPg8hBrgsoi9wIlP/cPM8vNCJ6iRkBAAA=
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5510;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=wR/FVaVxlxDH786yo8CJXTvR9zWjpozuFX7dATiNliQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMiwFgnnoJg4IRN9ahumCqJH+xy4EMiYgAvMj
 U201szxrMeJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjIsBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJICBAAozGkMEcJP6hQqNFcuP3XDC26njE7NGs
 HUHZGStpaDZmycz7FSqfaEf2naOSPZT2njT2fkk/EsznA1fJvankHK79WNx/zsYr+fhR9DFJHzM
 CCBgafdlO2NXop82nkHBGqm7++/SjTJGb9teJpb9+fDFJUhTHZVlG+wVmFSSBEm4oO6ECmuGSYy
 rYQtXIJWVBoChBt9jO8rEIIN0fOhYstuQjtPBR0ZR0UPKEew/oqwSATmh59qR8DYRNWSpG3klv0
 Ydp3S3XdZcYOFiYs7Nf38rchZOts1I8+WNcEf85jvwwhIeKReSg82iuCMMCd/Ng7HAce7J4GAfV
 6K9SpHiZULpXzQ8IaasV87ezTbVoUlc4vcveChbpn994WsbufIBo2LycZB+i7sgU5eeNMJh/DYx
 xEpA6jflYkd0Vp7Ir1EHavw730oLxJxdw9ztWbATkBPEj+TWIKSy7/RviR9TKsilXEJUjEm3gth
 2wazKg6l602QXyxlHpuaD8QSCYIQXXbArQIPFkPcO2mlUMygV7aI3VjwV+Nt4SNPQQLtUnnNbd4
 bVx7skMHh5pOT15d8aEMT170/sm3DmmGDg8hEDoLLoVISKrGTVUrH7GDfWh66f8ifsFJpVvP3PV
 jUyJ2ayo+1jvB65Ur6Ub226uiwTy7MYl2P3NDvH3LxhA2mz4UL1w=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015312_174516_211F085E 
X-CRM114-Status: GOOD (  27.78  )
X-Spam-Score: 1.2 (+)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpUaGlzIHNlcmllcyBleHBhbmRzIHRoZSBkZXZpY2UgdHJlZSBhbmQgZHJpdmVycyBmb3Ig
dGhlIHp4Mjk3NTIwdjMgYm9hcmQKZW5vdWdoIHRvIGVuYWJsZSB0aGUgRFdDMiBVU0IgY29udHJv
bGxlciBmb3VuZCBvbiB0aGlzIGJvYXJkLgoKVGhlIGluZGl2aWR1YWwgcGF0Y2hlcyBjb250YWlu
IGEgZGVzY3JpcHRpb24gb2Ygd2hhdCB0aGV5IGRvIGFuZCB0aGUgCnJhdGlvbmFsZSBmb3IgZGVz
aWduIGRlY2lzaW9ucy4gSGVyZSBpcyBhIHF1aWNrIG92ZXJ2aWV3OgoKUGF0Y2ggMTogRFQgYmlu
ZGluZ3MgZm9yIHRoZSBub2RlIGNvbnRhaW5pbmcgdGhlIG5lY2Vzc2FyeSBwb3dlciBjb250cm9s
cwpQYXRjaCAyOiBUaGUgcG93ZXIgZG9tYWluIGRyaXZlcgpQYXRjaCAzOiBBIG1pbmltYWwgVVNC
IFBIWSBkcml2ZXIKUGF0Y2ggNDogQWRkIGEgc3BlY2lmaWMgLmNvbXBhdGlibGUgZm9yIHRoZSBi
b2FyZCdzIGR3YzIgY29udHJvbGxlcgpQYXRjaCA1LCA2OiBMaW5rIGl0IHRvZ2V0aGVyIGluIHRo
ZSBEVFMKCkRlcGVuZGVuY2llczogVGhlIERUUyBwYXRjaGVzICg1LCA2KSBkZXBlbmQgb24gdGhl
IERUIGJpbmRpbmcgcGF0Y2hlcwooMSwgNCkuIFRoZSBkcml2ZXJzICgyLCAzKSBhcmUgYnVpbGQg
dGltZSBpbmRlcGVuZGVudCwgYnV0IHdvbid0IGRvIG11Y2gKd2l0aG91dCB0aGUgZGVjbGFyYXRp
b25zIGluIHRoZSBEVC4KClRoZSBNQUlOVEFJTkVSUyBhZGRpdGlvbnMgYXJlIGdvaW5nIHRvIGNh
dXNlIGlzc3VlcyB0aG91Z2guIE9uY2UgdGhlIApwYXRjaGVzIGhhdmUgYmVlbiByZXZpZXdlZCBJ
IGNhbiBlaXRoZXIgdGFrZSB0aGVtIG91dCBvciBjcmVhdGUgYW4gCmltbXV0YWJsZSBicmFuY2gu
CgpUaGUgb3BlbiBxdWVzdGlvbnM6CgoxKSBIb3cgbXVjaCBkb2N1bWVudGF0aW9uIGlzIGFwcHJv
cHJpYXRlIGluIHRoZSBiaW5kaW5nIC55YW1sPwoKSSB3YW50IHRvIGRvY3VtZW50IHRoZSBpZGVu
dGlmaWVkIHJlZ2lzdGVycyAqc29tZXdoZXJlKiwgYW5kIHNpbmNlIHRoZSAKeWFtbCBsaXZlcyBp
biBEb2N1bWVudGF0aW9uLyBJIHB1dCBpdCB0aGVyZS4gSSBkbyB1bmRlcnN0YW5kIHRob3VnaCBp
ZiAKdGhlIExpbnV4IGtlcm5lbCBkb2Vzbid0IHdhbnQgdG8gYmUgYSBiYWNrdXAgU29DIGRhdGFz
aGVldC4KCjIpIFBvd2VyIGRvbWFpbiB2cyByZXNldDoKClRoZSBwbSBkb21haW4gY29udHJvbGxl
ciBoYXMgYSByZXNldCwgaXNvbGF0aW9uIGFuZCBwb3dlciByZWdpc3RlciBmb3IgCmVhY2ggb2Yg
dGhlIDUgKG1heWJlIG1vcmUpIGRldmljZXMgaXQgY29udHJvbHMuIE15IGJpbmRpbmcgbGlua3Mg
dGhlbSAKdG9nZXRoZXIgaW50byAjcG93ZXItZG9tYWluLWNlbGxzLgoKVG8gc3RhcnQgdXAgdGhl
IEdTTSBjb250cm9sbGVyLCBpdHMgZHJpdmVyIHdpbGwgaGF2ZSB0byBhc3NlcnQgYW5kIApkZWFz
c2VydCB0aGUgcmVzZXQuIFRoZSBHU00gY29udHJvbGxlciAoRGVyaXZlZCBmcm9tIGFuIEluZmlu
ZW9uIApQTUI4ODc3KSBoYXMgYSBzZWxmLWFybWluZyB3YXRjaGRvZyBhbmQgYWZ0ZXIgMi41IG1z
IGl0IHN0b3BzIApyZXNwb25kaW5nLiBXaXRoIHRoZSBwb3dlciBkb21haW4gaXQgaXMgc29tZXdo
YXQgYXdrd2FyZDoKCmRldm1fcG1fcnVudGltZV9zZXRfYWN0aXZlX2VuYWJsZWQoKQpwbV9ydW50
aW1lX2dldF9ub3Jlc3VtZSgpCnBtX3J1bnRpbWVfcHV0X3N5bmNfc3VzcGVuZCgpCnBtX3J1bnRp
bWVfcmVzdW1lX2FuZF9nZXQoKQoKQW5kIGhvcGUgbm90aGluZyBlbHNlIGlzIGhvbGRpbmcgdGhl
IGRldmljZSBhbmQgdGhhdCBydW50aW1lIFBNIGlzIAphY3R1YWxseSBjb21waWxlZCBpbnRvIHRo
ZSBrZXJuZWwuCgpMaWZlIHdvdWxkIGJlIGVhc2llciBpZiBJIGV4cG9zZSB0aGUgR1NNIHJlc2V0
IGJpdHMgYXMgI3Jlc2V0LWNlbGxzLiAKT3RvaCwgSSdkIHByZWZlciBub3QgdG8gZG8gdGhhdCBm
b3IgVVNCLCBhcyBVU0IgYWxyZWFkeSBoYXMgMyBkaWZmZXJlbnQgCnJlc2V0IGNvbnRyb2xzIGFs
cmVhZHkgYW5kIGFkZGluZyBhbm90aGVyIGlzIGF3a3dhcmQuIEkgY291bGQgb2YgY291cnNlIAph
bHNvIGhpZGUgdGhlIFVTQiByZXNldCBhbmQgZXhwb3NlIHRoZSBHU00gcmVzZXRzLgoKRm9yIG5v
dyBJIHBvc3Rwb25lZCB0aGUgaXNzdWUgYW5kIGRvbid0IGFkZCBHU00gcmVsYXRlZCBjb250cm9s
cyB0byB0aGUgCmJpbmRpbmdzIGF0IGFsbC4KCi0tLQpDaGFuZ2VzIGluIHYzIChBbGwgU2FzaGlr
byk6Ci0gRHJvcCB0aGUgTUZEIGRldmljZSBmb3Igbm93LiBJdCB3aWxsIGJlIG5lZWRlZCBsYXRl
ciB3aGVuIHRoZSByZXNldApkcml2ZXIgZm9yIHRoZSBFdGhlcm5ldCBQSFkgaXMgYWRkZWQuCi0g
R2l2ZSB0aGUgZHdjMiBub2RlIGEgc3BlY2lmaWMgLmNvbXBhdGlibGUgaW4gYWRkaXRpb24gdG8g
dGhlIGZhbGxiYWNrCm9uZS4gTm8gcXVpcmtzIGFyZSBrbm93biBhdCB0aGlzIHBvaW50LCBzbyB0
aGUgZHJpdmVyIHdpbGwganVzdCB1c2UgdGhlCmZhbGxiYWNrLgotIFVudXNlZCBkZXYgbWVtYmVy
IGluIHRoZSBwbWRvbWFpbiBkcml2ZXIgcmVtb3ZlZAotIGRldmljZV9ub2RlX3RvX3JlZ21hcCBp
bnN0ZWFkIG9mIHN5c2Nvbl9ub2RlX3RvX3JlZ21hcCBpbiB0aGUgcGh5CmRyaXZlcgotIEVuYWJs
ZSB0aGUgVVNCIGNvbnRyb2xsZXIgaW4gYm9hcmQgc3BlY2lmaWMgRFRTIGZpbGVzIGluc3RlYWQg
b2YKZ2xvYmFsbHkuIFNhc2hpa28gc3VnZ2VzdGVkIHRoYXQsIGFuZCBhZnRlciBydW5uaW5nIGlu
dG8gc29tZSBtb3JlIGNsdWVzCmFib3V0IHdoYXQgWlRFIGludGVuZGVkIHRvIGRvIHdpdGggdGhl
IEhTSUMgY29udHJvbGxlciwgSSB0aGluayB0aGF0J3MgYQpyZWFzb25hYmxlIHRoaW5nIHRvIGRv
LgoKQ2hhbmdlcyBpbiB2MjoKLSBGaXhlZCBpc3N1ZXMgcG9pbnRlZCBvdXQgYnkgU2FzaGlrbwot
IFJlbW92ZWQgdGhlIHJlc2V0IG1mZCBjaGlsZCBmcm9tIHRoZSBzb2NzeXMgTUZEX0NFTExTIGxp
c3QgZm9yIG5vdywgCkknbGwgYWRkIGl0IHdoZW4gc3VibWl0dGluZyB0aGUgcmVsZXZhbnQgY29u
c3VtZXJzCi0gUmVtb3ZlZCBtYW51YWwgZGV2bGluayB0byBwbWRvbWFpbiBjb25zdW1lcnMKClRv
OiBTdGVmYW4gRMO2c2luZ2VyIDxzdGVmYW5kb2VzaW5nZXJAZ21haWwuY29tPgpUbzogUm9iIEhl
cnJpbmcgPHJvYmhAa2VybmVsLm9yZz4KVG86IEtyenlzenRvZiBLb3psb3dza2kgPGtyemsrZHRA
a2VybmVsLm9yZz4KVG86IENvbm9yIERvb2xleSA8Y29ub3IrZHRAa2VybmVsLm9yZz4KVG86IFBo
aWxpcHAgWmFiZWwgPHAuemFiZWxAcGVuZ3V0cm9uaXguZGU+ClRvOiBMZWUgSm9uZXMgPGxlZUBr
ZXJuZWwub3JnPgpUbzogVWxmIEhhbnNzb24gPHVsZmhAa2VybmVsLm9yZz4KVG86IFZpbm9kIEtv
dWwgPHZrb3VsQGtlcm5lbC5vcmc+ClRvOiBOZWlsIEFybXN0cm9uZyA8bmVpbC5hcm1zdHJvbmdA
bGluYXJvLm9yZz4KVG86IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaUBrZXJuZWwub3JnPgpU
bzogQWd1c3RpbiBTYW50aWFnbyBJc2FzbWVuZGkgPGlzYXNtZW5kaS5hZ3VzQGdtYWlsLmNvbT4K
VG86IE5hdmlkIEdoYWhyZW1hbmkgPGdoYWhyYW1hbmkubmF2aWRAZ21haWwuY29tPgpUbzogR3Jl
ZyBLcm9haC1IYXJ0bWFuIDxncmVna2hAbGludXhmb3VuZGF0aW9uLm9yZz4KQ2M6IGxpbnV4LWFy
bS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5v
cmcKQ2M6IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcKQ2M6IG1mZEBsaXN0cy5saW51eC5k
ZXYKQ2M6IGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZwpDYzogbGludXgtcGh5QGxpc3RzLmluZnJh
ZGVhZC5vcmcKQ2M6IGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmcKCi0tLQpTdGVmYW4gRMO2c2lu
Z2VyICg2KToKICAgICAgZHQtYmluZGluZ3M6IHNvYzogenRlOiBEb2N1bWVudCB6eDI5NzUyMHYz
IHNvY3N5cyBjb250cm9sbGVyCiAgICAgIHBtZG9tYWluOiB6dGU6IEFkZCBhIHp4Mjk3NTIwdjMg
cG93ZXIgZG9tYWluIGRyaXZlcgogICAgICBwaHk6IHp0ZTogQWRkIGEgengyOSBVU0IgUEhZIGRy
aXZlci4KICAgICAgZHQtYmluZGluZ3M6IHVzYjogZHdjMjogQWRkIFpURSB6eDI5NzUyMHYzIHVz
YgogICAgICBBUk06IGR0czogenRlOiBEZWNsYXJlIG5vZGVzIHRvIGVuYWJsZSB0aGUgYm9hcmQn
cyBkd2MyIGNvbnRyb2xsZXIKICAgICAgQVJNOiBkdHM6IHp0ZTogRGVjbGFyZSB0aGUgSFNJQyBj
b250cm9sbGVyIG5vZGUKCiAuLi4vYmluZGluZ3Mvc29jL3p0ZS96dGUsengyOTc1MjB2My1zb2Nz
eXMueWFtbCAgICB8IDEwMCArKysrKysrKwogRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL3VzYi9kd2MyLnlhbWwgICAgfCAgIDMgKwogTUFJTlRBSU5FUlMgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDQgKwogYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4
Mjk3NTIwdjMtZGxpbmstZHdyOTMybS5kdHMgfCAgIDQgKwogYXJjaC9hcm0vYm9vdC9kdHMvenRl
L3p4Mjk3NTIwdjMuZHRzaSAgICAgICAgICAgICAgfCAgNDggKysrKwogZHJpdmVycy9waHkvS2Nv
bmZpZyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMTIgKwogZHJpdmVycy9waHkv
TWFrZWZpbGUgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDEgKwogZHJpdmVycy9w
aHkvcGh5LXp4MjktdXNiLmMgICAgICAgICAgICAgICAgICAgICAgICAgfCAxODMgKysrKysrKysr
KysrKysKIGRyaXZlcnMvcG1kb21haW4vS2NvbmZpZyAgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgICAxICsKIGRyaXZlcnMvcG1kb21haW4vTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgICAxICsKIGRyaXZlcnMvcG1kb21haW4venRlL0tjb25maWcgICAgICAgICAgICAgICAg
ICAgICAgIHwgIDE3ICsrCiBkcml2ZXJzL3BtZG9tYWluL3p0ZS9NYWtlZmlsZSAgICAgICAgICAg
ICAgICAgICAgICB8ICAgMiArCiBkcml2ZXJzL3BtZG9tYWluL3p0ZS96eDI5NzUyMHYzLXBtLWRv
bWFpbi5jICAgICAgICB8IDI2OSArKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZHQtYmlu
ZGluZ3MvcG93ZXIvenRlLHp4Mjk3NTIwdjMtc29jc3lzLmggIHwgIDExICsKIGluY2x1ZGUvZHQt
YmluZGluZ3MvcmVzZXQvenRlLHp4Mjk3NTIwdjMtcmVzZXQuaCAgIHwgICAyICsKIDE1IGZpbGVz
IGNoYW5nZWQsIDY1OCBpbnNlcnRpb25zKCspCi0tLQpiYXNlLWNvbW1pdDogYWEwM2Y0YTJhMzg0
NjJkMWY1ZWZkZjFiNDdmN2I2OGI3MDM4ODQ1OQpjaGFuZ2UtaWQ6IDIwMjYxMTE3LXp4Mjl1c2It
YzNhOTBhYjU5MzU0CgpCZXN0IHJlZ2FyZHMsCi0tICAKU3RlZmFuIETDtnNpbmdlciA8c3RlZmFu
ZG9lc2luZ2VyQGdtYWlsLmNvbT4KCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
