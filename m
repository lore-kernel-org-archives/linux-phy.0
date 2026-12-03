Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B234F606A32D
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 15:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HaQ8g6X2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AC2P/0Vv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DLgbp+3HHSfwOqQtrxgyfr6C00JBbVDccDHnooLm8GE=; b=HaQ8g6X2nsdllphluK1WRwPRhE
	fDWdn7mL8D8Hfl0q/FnpmSnRLIJnjFM4ZHyQDZzAtkF16o6f6zXeP9mF/I/tU6GC9k/AzBz6VaEGc
	tBCVDlUGOpqtk0ckRitF2OKFqvzeUvXcLhCOLfX+ePTZljCmtxUcQGQGi+BJv0ekLLJlvhWaRmfEw
	6WM6IMww/ggJVCzy/7NQa/yw6tfeaebBucux88EjKAQWMaoib2/rDMH+ApUfDI581bh0DDbXAWhpv
	+2wNmxJp3g9O+pDEAG3CHiShu9a8INpPb+y+dUNNgf/tjTFBYgZOx0A3hVdYM1oRUdEf9D37bS9iS
	Z3CvNvfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8YU-0000000F6kt-1hdN;
	Thu, 03 Dec 2026 15:17:06 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8YO-0000000F6kA-3z1o
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 15:17:05 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6F17E4E4186D;
	Thu,  3 Dec 2026 15:16:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 33922604ED;
	Thu,  3 Dec 2026 15:16:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D64711EA174D;
	Thu, 03 Dec 2026 16:16:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796311013; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pBANsWrHiFs90wuQB33+W4Ao3us5rj+Yk9zML3BJYW4=;
	b=AC2P/0Vvm80WrA7eK7geGHaYTUIiUONZccFG/LX3Yda5enQyuz61cangjdV28cfDILOGcH
	VpYxyQ14N0/5Z+/Bg0VeatnEj1eWGlTely1Qb9wb5eFv38DIUraGL5CfOKiBHdaTien87T
	rfhVpkzKO/SwnWMOqPnbJEczJ7CkYsV3Q/DF83sUADqkw5uHlfCtwCvRivYy6RoXskDcHc
	2Sk1bqni4ClNnehhSKMFRlvRTdRy4jXwJDRIHw55jQcrrGAM+2uHANAD8DFw0SbuWwZCet
	66D/35L7CveW62K8/QFJ6p58k1y9YK7NYZoF9XgyVznFWqrnbKyhmHnxaf06/A==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2 22/22] phy: cadence-torrent: support 8 lanes on the sd0801 PHY
Date: Thu, 03 Dec 2026 16:16:50 +0100
Message-ID: <HLRI7mRBSmytOHg5raECzw@bootlin.com>
In-Reply-To: <sashiko-outbox-246107@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-22-0b493387347b@bootlin.com>
 <sashiko-outbox-246107@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071702_845880_70EB3894 
X-CRM114-Status: GOOD (  13.80  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkbmVzZGF5LCBEZWNlbWJlciAyLCAyMDI2IGF0IDQ6MzDigK9QTSwgc2FzaGlrby1ib3RA
a2VybmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNo
aWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0g
W0hpZ2hdIHBoeTogY2FkZW5jZS10b3JyZW50OiBtYXNrX2F2YWlsYWJsZV9sYW5lcyAweDBGIGJs
b2NrcyA4LWxhbmUKPiAgIHN1cHBvcnQKPiAtLQo+IAo+IGNvbW1pdCA0Y2QwN2IyMzkyOTg0ZmVi
ZTBkN2VkMjkzMjJmZGQ0MDE0YjlhZWUzCj4gQXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVuamFt
aW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gCj4gcGh5OiBjYWRlbmNlLXRvcnJlbnQ6IHN1cHBvcnQg
OCBsYW5lcyBvbiB0aGUgc2QwODAxIFBIWQo+IAo+IFRoaXMgY29tbWl0IHJhaXNlcyBNQVhfTlVN
X0xBTkVTIGZyb20gNCB0byA4IHRvIHN1cHBvcnQgdXAgdG8gOCBsYW5lcyBvbgo+IHRoZSBDYWRl
bmNlIFRvcnJlbnQgU0QwODAxIFBIWS4KPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9j
YWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNh
ZGVuY2UtdG9ycmVudC5jCj4gPiBpbmRleCAyMWFkNmMzMGEzZjIwLi41YTNlMzA3ZjZjOTY5IDEw
MDY0NAo+ID4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMK
PiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiBA
QCAtMjIsNyArMjIsNyBAQAo+ID4gICNpbmNsdWRlIDxsaW51eC9yZXNldC5oPgo+ID4gIAo+ID4g
ICNkZWZpbmUgREVGQVVMVF9OVU1fTEFORVMJNAo+ID4gLSNkZWZpbmUgTUFYX05VTV9MQU5FUwkJ
NAo+ID4gKyNkZWZpbmUgTUFYX05VTV9MQU5FUwkJOAo+IAo+IFtTZXZlcml0eTogSGlnaF0KPiBE
b2VzIGNkbnNfbWFwX3RvcnJlbnQubWFza19hdmFpbGFibGVfbGFuZXMgYWxzbyBuZWVkIHRvIGJl
IHVwZGF0ZWQgZnJvbQo+IDB4MEYgdG8gMHhGRj8KCk5vLCBpdCBzaG91bGQgbm90IGJlIHVwZGF0
ZWQgdG8gMHhGRiwgc2luY2UgdGhlIGhhcmR3YXJlIGFzc29jaWF0ZWQgd2l0aAp0aGVzZSBjb21w
YXRpYmxlcyBvbmx5IGhhcyA0IGxhbmVzLiBUaGlzIGNvbW1pdCBjb3VsZCBiZSBkcm9wcGVkIGZv
ciBub3csCnNpbmNlIHRoZXJlIGlzIG5vIGhhcmR3YXJlIEknbSBhd2FyZSBvZiB0aGF0IGhhcyA4
IGxhbmVzLgogCj4gdHBfc2V0X3VzZWRfbGFuZXMoKSBjaGVja3MgbWFza19sYW5lcyBhZ2FpbnN0
Cj4gdHBfZGF0YS0+aW5pdF9kYXRhLT5tYXNrX2F2YWlsYWJsZV9sYW5lcywgd2hpY2ggaXMgc3Rp
bGwgMHgwRiBpbgo+IGNkbnNfbWFwX3RvcnJlbnQsIHNvIHByb2JpbmcgYW55IHN1Ym5vZGUgdGhh
dCB1c2VzIGxhbmVzIDQuLjcgd2lsbCBmYWlsCj4gd2l0aCAtRUlOVkFMLgo+IAo+IAoKCi0tIApC
ZW5qYW1pbiBSb2JpbiwgQm9vdGxpbgpFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVy
aW5nCmh0dHBzOi8vYm9vdGxpbi5jb20KCgoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0Cmxp
bnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
