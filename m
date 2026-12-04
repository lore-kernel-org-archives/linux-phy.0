Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85CC606A33D
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 14:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N/tI1qto;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yPtqCZrm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QrVda5CZoT2aBT9KcyXLm3c2fsxU8vmDc1BELqkvY3k=; b=N/tI1qto1wuAx33pAfKgiOMqkh
	qYsdYGLWvPwW+4DuBGwqeveeY2hwcaqWMsqnqasS5VtEI9yfZf466MzxgDoaOahTycg7LFW1iX/y5
	runfBxOGvkCFclj/lET10A5y+tvv2UTC7JShZfrdZlpCTLhuMebglCg1oAnHXQVQelJmzfKGSfehp
	K2KloXTo6B+kMirymCvB1hymu4MqJAylPJiH2RDyzcs7fw0/rpWFGIXJjOmHcYJZlCaxhv3HqY7vN
	vbWpk5h82aE7+HitFIDpj2orxEEQZ2nEnWB3K6hGD3E5LVPSTIL8un7EFbT4k1Ez0kSwC5/Ow27Zy
	CY4mqjKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTq8-00000000Vi8-1VbT;
	Fri, 04 Dec 2026 14:00:52 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTpu-00000000VdH-1ilJ
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 14:00:42 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4F14D4E41888;
	Fri,  4 Dec 2026 14:00:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1A3A8603C4;
	Fri,  4 Dec 2026 14:00:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3DEAC11EA180A;
	Fri, 04 Dec 2026 15:00:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796392820; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dgTEcFZyM6a44jCFPnbF/UssVd6JYO/i5Rghno3ZqYY=;
	b=yPtqCZrmvPrlacpOzoCBOkWfKwlroa3z5PLpwAa5SBKhqeVKqw+9kBGh78lTXOiR95vxpw
	vvKQ4U0oiquOZrkwc8VscL98J2+/DwL66GoYilk5xkHppxfw/l5GrfEhgZE8JkIB3Jl5f5
	vi6VXVTE4PaWFMnprC8oIEP8GOsscFLwjAf7FCINAjQjsoyZm4fdQo2ELd4k5MvAuKok1F
	h5QpL1X6aoh+m56yfJDyYJgrwC64xYJ76HwOs2fFYmW7pnG7XjNY7BbIXJ1RKM+dibrN/V
	QLtP2swU1SooM5K7UeGD1HHpY3O5V0b9M7IWkmN64eDy+TQbGA5h3fI/uXsRgw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Swapnil Kashinath Jakhade <sjakhade@cadence.com>
Cc: "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 Milind Parab <mparab@cadence.com>
Subject: Re: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register address
Date: Fri, 04 Dec 2026 15:00:00 +0100
Message-ID: <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
In-Reply-To: <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-6-0b493387347b@bootlin.com>
 <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060031_403303_96BA2C18 
X-CRM114-Status: GOOD (  23.92  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IGF0IDEyOjUw4oCvUE0sIFN3YXBuaWwgS2FzaGlu
YXRoIEpha2hhZGUgd3JvdGU6Cj4gPiBGcm9tOiBEbWl0cnkgR3V6bWFuIDxEbWl0cnkuR3V6bWFu
QG1vYmlsZXllLmNvbT4KPiA+IAo+ID4gVGhlIGFkZHJlc3Mgb2YgcmVnaXN0ZXIgYFJYX0RJQUdf
TlFTVF9DVFJMYCBpcyBkZWZpbmVkIGFzIDB4MDFFNS4KPiA+IEFjY29yZGluZyB0byB0aGUgZGF0
YXNoZWV0LCB0aGUgY29ycmVjdCBhZGRyZXNzIGlzIDB4MDFFNi4KPiA+IAo+ID4gRml4IHRoZSBy
ZWdpc3RlciBhZGRyZXNzIHZhbHVlIGJ5IHJlcGxhY2luZyBgMHgwMUU1YCB3aXRoIGAweDAxRTZg
Lgo+ID4gCj4gCj4gQ291bGQgeW91IHBsZWFzZSBjbGFyaWZ5IHdoaWNoIGRhdGFzaGVldCBpcyBi
ZWluZyByZWZlcmVuY2VkIGhlcmU/IFRoZSBlYXJsaWVyIHJlZ2lzdGVyCj4gb2Zmc2V0IGlzIGNv
cnJlY3QgKGFzIHBlciBjZG5fc2QwODAxX3QxNmZmY19wbWFzcGVjX3IxMzBfdjAuMjQucGRmKSBm
b3IgdGhlIFRvcnJlbnQgKFNEMDgwMSkKPiBQSFkgaW1wbGVtZW50ZWQgb24gdGhlIFQxNkZGQyBw
cm9jZXNzIG5vZGUuCj4gUmVnaXN0ZXIgb2Zmc2V0cyBtYXkgZGlmZmVyIHNsaWdodGx5IGFjcm9z
cyBpbXBsZW1lbnRhdGlvbnMgYmFzZWQgb24gZGlmZmVyZW50IHByb2Nlc3Mgbm9kZXMsCj4gc28s
IHRoaXMgbWF5IG5lZWQgYSBwcm9wZXIgaGFuZGxpbmcuCgpJIGhhdmUgdGhlIGZvbGxvd2luZyB2
ZXJzaW9ucywgcHJvdmlkZWQgYnkgTW9iaWxleWU6CiAtIGNkbl9zZDA4MDFfdDVnX2ludGdyZ3Vp
ZGVfcjEzMF92Mi45LnBkZiAoSVAgUmV2OiBSMTMwIC0gRG9jIFJldjogVjAuMTEsCiAgIEp1bmUg
MDEsIDIwMjMpCiAtIGNkbl9zZDA4MDFfdDVnX3BtYXNwZWNfcjEzMF92MC4xNC5wZGYKCkkgaGF2
ZSBub3QgY2hlY2tlZCwgeWV0LCB3aXRoIERtaXRyeSBHdXptYW4gd2h5IHRoaXMgZml4IHdhcyBt
YWRlOwpJJ20gZ29pbmcgdG8gYXNrIGhpbS4KClJpZ2h0IGFmdGVyIHJlY2VpdmluZyB5b3VyIGVt
YWlsLCBJIGNoZWNrZWQgb24gdGhlIEo3ODRTNFhFVk0KKFRTTUMtMTYsIHJldiAxMzApLiBUaGUg
YWRkcmVzcyAweDA1MDc4M0NBIChyZWdpc3RlciBvZmZzZXQgMHgwMUU1KQpyZXR1cm5zIDB4MEI5
OCwgd2hpY2ggaXMgdGhlIGRlZmF1bHQgdmFsdWUgb2YgUlhfRElBR19OUVNUX0NUUkwuCgpTbyBp
dCBsb29rcyBsaWtlIHRoZSBwcmV2aW91cyBhZGRyZXNzIGZvciBSWF9ESUFHX05RU1RfQ1RSTCB3
YXMgcmlnaHQKSSB3aWxsIGRyb3AgdGhhdCBwYXRjaCAoYXQgbGVhc3QgaW4gaXRzIGN1cnJlbnQg
Zm9ybSkgaW4gdjMuCgpJIHRyaWVkIHRvIGNoZWNrIHRoZSBkZWZhdWx0IHZhbHVlcyBvZiB0aGUg
c3Vycm91bmRpbmcgcmVnaXN0ZXJzLApidXQgbW9zdCBvZiB0aGUgZXhwZWN0ZWQgdmFsdWVzIGRv
IG5vdCBtYXRjaC4gV2FzIHRoZQpSWF9ESUFHX0RGRV9BTVBfVFVORV80IHJlZ2lzdGVyIGRyb3Bw
ZWQ/CgpEbyB5b3Uga25vdyB3aGV0aGVyIGEgbW9yZSByZWNlbnQgdmVyc2lvbiBvZiB0aGUgdXNl
ciBndWlkZSBjYW4gYmUgc2hhcmVkPwpJIHdpbGwgYXNrIE1vYmlsZXllIChhZ2FpbiksIGJ1dCB0
aGV5IHByZXZpb3VzbHkgc2FpZCB0aGF0IGl0IGlzIHRoZSBsYXRlc3QKdmVyc2lvbiB0aGV5IGhh
dmUgZm9yIGludGVncmF0aW5nIHRoZSBUb3JyZW50IFBIWSBpbiB0aGVpciBTb0MuCgo+IAo+IFRo
YW5rcyAmIHJlZ2FyZHMsCj4gU3dhcG5pbAo+IAo+ID4gRml4ZXM6IDZiY2YzY2IzMDAzNyAoInBo
eTogY2FkZW5jZS10b3JyZW50OiBBZGQgc3VwcG9ydCBmb3IgUEhZIG11bHRpbGluawo+ID4gY29u
ZmlndXJhdGlvbiIpCj4gPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+ID4gU2lnbmVkLW9m
Zi1ieTogRG1pdHJ5IEd1em1hbiA8RG1pdHJ5Lkd1em1hbkBtb2JpbGV5ZS5jb20+Cj4gPiBbQmVu
amFtaW46IENvbW1pdCBtZXNzYWdlIHJlZm9ybXVsYXRlZF0KPiA+IFNpZ25lZC1vZmYtYnk6IEJl
bmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KPiA+IC0tLQo+ID4gIGRy
aXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jIHwgMiArLQo+ID4gIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+ID4gCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+IGIvZHJp
dmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+IGluZGV4IDQyZDYwMTAy
YzBmOC4uOWIzYWU3M2M0ZDc4IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9w
aHktY2FkZW5jZS10b3JyZW50LmMKPiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNh
ZGVuY2UtdG9ycmVudC5jCj4gPiBAQCAtMjE3LDcgKzIxNyw3IEBACj4gPiAgI2RlZmluZSBSWF9E
SUFHX0RGRV9BTVBfVFVORV8yCQkweDAxRTJVCj4gPiAgI2RlZmluZSBSWF9ESUFHX0RGRV9BTVBf
VFVORV8zCQkweDAxRTNVCj4gPiAgI2RlZmluZSBSWF9ESUFHX1JFRV9EQUNfQ1RSTAkJMHgwMUU0
VQo+ID4gLSNkZWZpbmUgUlhfRElBR19OUVNUX0NUUkwJCTB4MDFFNVUKPiA+ICsjZGVmaW5lIFJY
X0RJQUdfTlFTVF9DVFJMCQkweDAxRTZVCj4gPiAgI2RlZmluZSBSWF9ESUFHX1NJR0RFVF9UVU5F
CQkweDAxRThVCj4gPiAgI2RlZmluZSBSWF9ESUFHX1BJX1JBVEUJCQkweDAxRjRVCj4gPiAgI2Rl
ZmluZSBSWF9ESUFHX1BJX0NBUAkJCTB4MDFGNVUKPiA+IAo+ID4gLS0KPiA+IDIuNTYuMQo+IAo+
IAoKCi0tIApCZW5qYW1pbiBSb2JpbiwgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVs
IGVuZ2luZWVyaW5nCmh0dHBzOi8vYm9vdGxpbi5jb20KCgoKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
