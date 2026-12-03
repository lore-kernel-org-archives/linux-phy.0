Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5356606A32F
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sju/RErb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2I84BWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tbPXePQ0+TXLDMvpB1bmTtUHDuN4XBMxiA3H8VpWpPE=; b=Sju/RErbPM9Jx15A6yjyk1UZVy
	v3FM3eAKPusoGmAMV0GfBEax/a27Gjj6UrmGqosCvbvvqTaiFknQXNUKK9GHGm8mhH3Qf6zRf0YxE
	bYyaN/luf3SCgBhqn3Uv6mvBBj/0SmMjJoO+OEJX4Zyi/y/lvwzTN+CCCLvz9wqtxiDrFCZYEyPci
	+V/Wsd+pZlKfIFINVX7kbQiqgmsODuDbDfqqal0uPYGlVTLPa69+ptPtlN9HuLA8d55v2ZlzbZmzr
	EqPXnwuqnF4tKofT2xGQVCKGHrHGsBkKCQizhvOnPEqL1UZJ+t7/cHcLNlOCFsM/jk+KdQKuoePy4
	xybnmKHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Rh-0000000EJhj-29vM;
	Thu, 03 Dec 2026 10:53:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Rf-0000000EJgc-0QpJ
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:53:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E3FC6261B;
	Thu,  3 Dec 2026 10:53:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F061F00893;
	Thu,  3 Dec 2026 10:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295226;
	bh=QKQQ1yENIj5mTzN+2ZffqpDNZFh2KNBG9L2ak02cbBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2I84BWb90LZMwOMqAKoogRdNSvOM3IhkPrN997h/HusaQRHxFWjg4/s85RNcO6Em
	 Th2zQg4fQ55SQ9Gv1kCa6f9xHmpF7c7w2d7wNWWugD8qSIFjVqYxBjYuDF54qKFXUY
	 r4XgCGsjwZRtvZ4bIaVvDAfACb3StVP0NKst4IFowBsD8p72+6yLsZpel6z179zFJe
	 bGfE67B3BLRb1akRaX/tqO/AB3eyqL+ZIHYND96u9NRH3+6WwuTXMr9NnSagidS4v2
	 WmzeWuqNbRJTNXgISh6qQEHEX4AjVbjj9vqF5JBtqCGtlhzbunDalQNQedbCENc4e4
	 Nb1P4OfLBio8g==
Message-ID: <sashiko-outbox-247620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 10:53:45 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21zbTogdW52ZXJp
ZmllZCBkYXRhXzU3ayByZWdfYnVzX2J3IGZvciBOb3JkIGFmdGVyIHYxCiAgcmV2aWV3IHF1ZXN0
aW9uCi0tCgpjb21taXQgNDkwMWVlYzBiOWJmOGY0OGZiODc3OWU3N2RhOTIxZmMyNmU2ZTg2NwpB
dXRob3I6IE1haGFkZXZhbiBQIDxtYWhhZGV2YW4ucEBvc3MucXVhbGNvbW0uY29tPgoKZHJtL21z
bTogbWRzczogQWRkIHN1cHBvcnQgZm9yIE1EU1Mgb24gTm9yZAoKVGhpcyBjb21taXQgYWRkcyB0
aGUgcWNvbSxub3JkLW1kc3MgY29tcGF0aWJsZSBzdHJpbmcgdG8gbWRzc19kdF9tYXRjaCwKbWFw
cGluZyBpdCB0byBkYXRhXzU3ay4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tc20v
bXNtX21kc3MuYyBiL2RyaXZlcnMvZ3B1L2RybS9tc20vbXNtX21kc3MuYwo+IGluZGV4IDI1OWQz
NjI0NzVjODEuLjRhYjc3ZGE2OTI1MGEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL21z
bS9tc21fbWRzcy5jCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL21zbS9tc21fbWRzcy5jCj4gQEAg
LTU0Nyw2ICs1NDcsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBtZHNzX2R0
X21hdGNoW10gPSB7Cj4gIAl7IC5jb21wYXRpYmxlID0gInFjb20sa2FhbmFwYWxpLW1kc3MiLCAu
ZGF0YSA9ICZkYXRhXzU3ayB9LAo+ICAJeyAuY29tcGF0aWJsZSA9ICJxY29tLG1pbG9zLW1kc3Mi
LCAuZGF0YSA9ICZkYXRhXzE0ayB9LAo+ICAJeyAuY29tcGF0aWJsZSA9ICJxY29tLG1zbTg5OTgt
bWRzcyIsIC5kYXRhID0gJmRhdGFfNzZrOCB9LAo+ICsJeyAuY29tcGF0aWJsZSA9ICJxY29tLG5v
cmQtbWRzcyIsIC5kYXRhID0gJmRhdGFfNTdrIH0sCgpbU2V2ZXJpdHk6IE1lZGl1bV0KSXMgZGF0
YV81N2sgKDU3MDAwIGtCcHMpIHRoZSBhY3R1YWwgcmVnX2J1c19idyByZXF1aXJlbWVudCBmb3Ig
Tm9yZD8KCm1zbV9tZHNzX2VuYWJsZSgpIHZvdGVzIHJlZ19idXNfYncgYXMgdGhlIHBlYWsgYmFu
ZHdpZHRoIG9uIHRoZSBjcHUtY2ZnCmludGVyY29ubmVjdCBwYXRoLiAgSWYgNTcwMDAga0JwcyB1
bmRlci12b3RlcyBOb3JkLCBNRFNTIHJlZ2lzdGVyIGFjY2Vzc2VzCmNhbiBzdGFsbCBvciB0aW1l
IG91dDsgaWYgaXQgb3Zlci12b3RlcywgQ05PQyBkcmF3cyBleHRyYSBwb3dlciB3aGlsZQpkaXNw
bGF5IGlzIGFjdGl2ZS4KCmRyaXZlcnMvaW50ZXJjb25uZWN0L3Fjb20vbm9yZC5jIGhhcyBubyBC
Q00gYmFuZHdpZHRoIHRhYmxlLCBhbmQgb3RoZXIKcGxhdGZvcm1zIHZhcnkgKG1pbG9zIHVzZXMg
ZGF0YV8xNGssIHdoaWxlIGR1YWwtTURTUyBzaWJsaW5ncyBzYTg3NzVwIGFuZApxY3M4MzAwIHVz
ZSBkYXRhXzc0aykuICBDb25maXJtaW5nIHJlZ19idXNfYncgYWdhaW5zdCBOb3JkJ3MgdmVuZG9y
IERUIGFuZApkb2N1bWVudGluZyB3aHkgaXQgYXBwbGllcyB3b3VsZCBzZXR0bGUgdGhpcy4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAy
NjEyMDMtbm9yZC1kcnYtZHQtdjQtMC1hODk5ZDIzYWYwN2FAb3NzLnF1YWxjb21tLmNvbT9wYXJ0
PTcKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBo
eQo=
