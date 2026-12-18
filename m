Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8B1606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dT+ey7xQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWtX1HrP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rls/UNVrRhsN8v4MByttGxpUPPwAXkEnB7ocGqImr3Y=; b=dT+ey7xQRTiaUXkMXBUwVeEUDc
	hqIZLiYZCfjWsWztBebIi3ZNcSGOC+MzQvmFgjpEs74Z+oHm0xiSh7Og3m7UCHGqid3pXHFKc6wuc
	O//kEsRqMMkfDj81iufr5TwuKdnLSt5odI4q2/DIE9WSCNmCAaR8hZ6CMhvV3Inda088q8JGF5fvA
	nLP02VR+s4Oj50V3ViYK8dd7lHp5suaiTLSgkTiVbwyLXvtn1gd+shbq84eXhgFkt/fN3RaLeiu3e
	w4bl41uNZl0O+6grm8z04kBBGcFLWAxlldbngXYZW/AEX8tuLBvzhAwDZCi5KIkwIlOygR6aEG4CH
	rGmV9Tzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRL8-00000001Jml-20xy;
	Fri, 18 Dec 2026 06:21:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRL6-00000001JmU-0oQO
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:21:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7657540BF7;
	Fri, 18 Dec 2026 06:21:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06CBD1F000D9;
	Fri, 18 Dec 2026 06:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574871;
	bh=c3Rpb5QlYiaaUZlmocdqXUpgwknZ/VkYCBvZppVG98A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JWtX1HrPDZaIC9QXVER8E5yZ2HC+o4dqHl0iz2g84NoyXBmGx6Y4lLVdMniMGSBMa
	 he630q6x8MQKKDZB2Bs6PWbrEBtyg5dX6mi65TYyRY5QjGZ0/QLKiME/dUgJjkT3j9
	 g5CMOn5cJsZQt2lc5x9r68kjyQEOylWmZbte1rhqRgX+iWPGlE0Ps5WlaUkYb2xNcB
	 +u5e9V8B+x+Qg65D6AZDakY0+E5q1QPC4stEpKjhML16rtctDcI0WHRpo10UsrutrE
	 uJy7iM81RnSF+c8vd34BUF/mhpK7w2oyiRwS6Y9C3HVzLI+9iMqW6MiQqHttuTNoxj
	 uKqwTVfHeyxEw==
Message-ID: <sashiko-outbox-276827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 06:21:10 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tLWlwcTgw
NngtdXNiOiBtaXNzaW5nIHJ1bnRpbWUgUE0gcGlucyBNU004OTc0IFZERF9DWAogIE9QUCB2b3Rl
Ci0tCgpjb21taXQgMTk3ODhmNWE0NTRmNWRiNWUyOTc5NzBiZWE1ZWRiNDk2YTVhMDA2NQpBdXRo
b3I6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRyeS5iYXJ5c2hrb3ZAb3NzLnF1YWxjb21tLmNvbT4K
CnBoeTogcWNvbS1pcHE4MDZ4LXVzYjogYWRkIE1TTTg5NzQgSFMgUEhZIHN1cHBvcnQKClRoaXMg
cGF0Y2ggYWRkcyBzdXBwb3J0IGZvciB0aGUgTVNNODk3NCBoaWdoLXNwZWVkIFVTQiBQSFkgdG8g
dGhlCnFjb20taXBxODA2eC11c2IgZHJpdmVyIHdpdGggaXRzIG93biBpbml0IHNlcXVlbmNlLCBw
cmVzZXJ2aW5nIHRoZQpwb3dlci1vbiByZWZlcmVuY2UgZnJlcXVlbmN5IHNlbGVjdGlvbiBzdHJh
cHMgYW5kIHByb2dyYW1taW5nIHRoZQpTb0Mtc3BlY2lmaWMgdHVuaW5nIHZhbHVlLiBJdCBhbHNv
IHNraXBzIGNsa19zZXRfcmF0ZSgpIHdoZW4gdGhlCnBsYXRmb3JtIGRhdGEgZG9lcyBub3Qgc3Bl
Y2lmeSBhIHJlZmVyZW5jZSBjbG9jayByYXRlLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkv
cXVhbGNvbW0vcGh5LXFjb20taXBxODA2eC11c2IuYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3Bo
eS1xY29tLWlwcTgwNngtdXNiLmMKPiBpbmRleCAxYTA1MzFkNWVkYjgxLi4zNTJiOWZhMjlhYjA4
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLWlwcTgwNngtdXNi
LmMKPiArKysgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1pcHE4MDZ4LXVzYi5jCgpb
IC4uLiBdCgo+IEBAIC00NzYsNiArNTIxLDggQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZp
Y2VfaWQgcWNvbV9pcHE4MDZ4X3VzYl9waHlfdGFibGVbXSA9IHsKPiAgCSAgLmRhdGEgPSAmcWNv
bV9pcHE4MDZ4X3VzYl9oc19kcnZkYXRhIH0sCj4gIAl7IC5jb21wYXRpYmxlID0gInFjb20saXBx
ODA2eC11c2ItcGh5LXNzIiwKPiAgCSAgLmRhdGEgPSAmcWNvbV9pcHE4MDZ4X3VzYl9zc19kcnZk
YXRhIH0sCj4gKwl7IC5jb21wYXRpYmxlID0gInFjb20sbXNtODk3NC11c2ItcGh5LWhzIiwKPiAr
CSAgLmRhdGEgPSAmcWNvbV9tc204OTc0X3VzYl9oc19kcnZkYXRhIH0sCj4gIAl7IC8qIFNlbnRp
bmVsICovIH0KPiAgfTsKPiAgTU9EVUxFX0RFVklDRV9UQUJMRShvZiwgcWNvbV9pcHE4MDZ4X3Vz
Yl9waHlfdGFibGUpOwo+IEBAIC00OTQsNiArNTQxLDcgQEAgc3RhdGljIGludCBxY29tX2lwcTgw
NnhfdXNiX3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICAJCXJldHVy
biAtRU5PTUVNOwo+ICAKPiAgCWRhdGEgPSBvZl9kZXZpY2VfZ2V0X21hdGNoX2RhdGEoJnBkZXYt
PmRldik7Cj4gKwlwaHlfZHdjMy0+ZHJ2ZGF0YSA9IGRhdGE7Cj4gIAo+ICAJcGh5X2R3YzMtPmRl
diA9ICZwZGV2LT5kZXY7Cj4gIAo+IEBAIC01MTQsNyArNTYyLDggQEAgc3RhdGljIGludCBxY29t
X2lwcTgwNnhfdXNiX3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICAJ
CXJldHVybiBQVFJfRVJSKHBoeV9kd2MzLT5yZWZfY2xrKTsKPiAgCX0KPiAgCj4gLQljbGtfc2V0
X3JhdGUocGh5X2R3YzMtPnJlZl9jbGssIGRhdGEtPmNsa19yYXRlKTsKPiArCWlmIChkYXRhLT5j
bGtfcmF0ZSkKPiArCQljbGtfc2V0X3JhdGUocGh5X2R3YzMtPnJlZl9jbGssIGRhdGEtPmNsa19y
YXRlKTsKPiAgCj4gIAlwaHlfZHdjMy0+eG9fY2xrID0gZGV2bV9jbGtfZ2V0X29wdGlvbmFsKHBo
eV9kd2MzLT5kZXYsICJ4byIpOwo+ICAJaWYgKElTX0VSUihwaHlfZHdjMy0+eG9fY2xrKSkKCltT
ZXZlcml0eTogTWVkaXVtXQpEb2VzIHFjb21faXBxODA2eF91c2JfcGh5X3Byb2JlKCkgcGluIHRo
ZSBNU004OTc0IFZERF9DWCBPUFAgdm90ZSBhY3RpdmUKYmVjYXVzZSBydW50aW1lIFBNIGlzIG5l
dmVyIGVuYWJsZWQ/CgpUaGUgcWNvbSxtc204OTc0LXVzYi1waHktaHMgYmluZGluZyByZXF1aXJl
cyBwb3dlci1kb21haW5zIGFuZApyZXF1aXJlZC1vcHBzLCBzbyBwbGF0Zm9ybV9wcm9iZSgpIGF0
dGFjaGVzIHRoZSBnZW5wZCBhbmQgc2V0cyB0aGUKZGVmYXVsdCBub21pbmFsIHBlcmZvcm1hbmNl
IHN0YXRlIG9uIHByb2JlLiAgZ2VucGQgb25seSBkcm9wcyB0aGF0IHZvdGUKaW4gZ2VucGRfcnVu
dGltZV9zdXNwZW5kKCkgb3Igb24gZHJpdmVyIHVuYmluZC4KCkJlY2F1c2UgcGh5X2NyZWF0ZSgp
IG9ubHkgZW5hYmxlcyBydW50aW1lIFBNIG9uIHBoeS0+ZGV2IHdoZW4KcG1fcnVudGltZV9lbmFi
bGVkKGRldikgaXMgYWxyZWFkeSB0cnVlIG9uIHRoZSBwcm92aWRlciBkZXZpY2UsIGxlYXZpbmcK
cnVudGltZSBQTSBkaXNhYmxlZCBtZWFucyB0aGUgVkREX0NYIHBvd2VyIGRvbWFpbiBhbmQgaXRz
IG5vbWluYWwgT1BQCnZvdGUgc3RheSBwaW5uZWQgZXZlbiB3aGVuIHRoZSBQSFkgaXMgdW51c2Vk
IG9yIGV4aXRlZC4KCkNhbGxpbmcgZGV2bV9wbV9ydW50aW1lX2VuYWJsZShwaHlfZHdjMy0+ZGV2
KSBiZWZvcmUgZGV2bV9waHlfY3JlYXRlKCkKd291bGQgbGV0IHRoZSBQSFkgY29yZSBtYW5hZ2Ug
cnVudGltZSBQTSBhbmQgZHJvcCB0aGUgdm90ZSB3aGVuIGlkbGUuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE4LW1zbTg5NzQt
dXNiMy12NC0wLWM1NzMzMGU1NWI1ZUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MTEKCi0tIApsaW51
eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
