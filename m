Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E807F606A32C
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IxEYq1PQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAKe1MN8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FJjc2cm7LRCzmiVhajVnm/X4XyQoGssCdsvNOWEAnJ4=; b=IxEYq1PQy7FIfSW1D7H9A8Wjq7
	NtsTgGmAxC/Q0K/NqigIX7H4GNeasW024EBPWFnFgTnV+A6ogjDSYlBSOEGnPTAAU1D7otQp5a0Ec
	l2aS+6ooNxIjmt9MHuEJv3rFdpBlBIE5DKRkKr4r6NoAcH6AjXXGH7WNfvFMrMVe27x94yFrMBC6k
	OU5K72UxNt84vZokOQJEcWx2FvYqNGMxdc5K0DvBXQEVn+vmlCqVlBQTAJ7lEw+P+FYRi0L/IMojM
	w4sRSR+2jzvxVTYTVWWOjkhU6F96pcPqg8cg+hDRNJr72ZnvuxvQ4+r+mN9v3+P+DsiNR4SOFogv+
	1NyoPG6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4SL-0000000EJl5-2Ysj;
	Thu, 03 Dec 2026 10:54:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4SK-0000000EJks-27x5
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:54:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF3CE611B0;
	Thu,  3 Dec 2026 10:54:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4664D1F000C1;
	Thu,  3 Dec 2026 10:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295267;
	bh=oHPJenRtBptQB49ZQ9KvPGyVsvZwt6BQjSXnJchkCUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAKe1MN8si8/V/b2dXRko2LqVAIgxReBDsMDc/G1GQASkF4ASzkD8aluNweg8w4ii
	 qpDauqoYGlE3IVRqzDoX6R7eralW0T0lvu2TtGkKUTazvA2/VtKimLgs0E1FIN0+gj
	 d/K4w/tHyGLq9xS4amto00rfOtHdM+VbPsFTzflvUbF/ihHmkgLJ2XK6Evgop3uFLJ
	 KL5pVTFGYUV9mDp2u9fo6jHZZ2AkNHwdMoEyd+9+bl0EQaI00TK1Sr/+MyTqxh6XuE
	 zX2I/4yoia+V0fPiLJwnvGa8iul17B2swZluDGv1lGmUDdIYGjA0KwPTSdEuDrR5z/
	 XDcSzJhJ3vs3A==
Message-ID: <sashiko-outbox-247622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 10:54:26 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21zbS9kcDogTm9yZCBN
RFNTMSBEUCBhZGRyZXNzZXMgY29uZmxhdGVkIGludG8KICBtc21fZHBfZGVzY19zYTg3NzVwCi0t
Cgpjb21taXQgNmI2NmI4N2M3YzBmODEyNmVkYmIyZTQ4ODRmYzUyNTU4ZTM1ZGJlZgpBdXRob3I6
IE1haGFkZXZhbiBQIDxtYWhhZGV2YW4ucEBvc3MucXVhbGNvbW0uY29tPgoKZHJtL21zbS9kcDog
QWRkIHN1cHBvcnQgZm9yIERQIGNvbnRyb2xsZXJzIG9uIE5vcmQKClRoaXMgY29tbWl0IGFwcGVu
ZHMgdGhlIHR3byBOb3JkIE1EU1MxIERpc3BsYXlQb3J0IGNvbnRyb2xsZXIgSU8gc3RhcnQKYWRk
cmVzc2VzICgweDA4ZDU0MDAwIGFuZCAweDA4ZDVjMDAwKSB0byB0aGUgZXhpc3RpbmcgbXNtX2Rw
X2Rlc2Nfc2E4Nzc1cApkZXNjcmlwdG9yIHRhYmxlLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9n
cHUvZHJtL21zbS9kcC9kcF9kaXNwbGF5LmMgYi9kcml2ZXJzL2dwdS9kcm0vbXNtL2RwL2RwX2Rp
c3BsYXkuYwo+IGluZGV4IGMwYzE1MGUyYzU3NTguLmVkYTMxNzViMDQwNmQgMTAwNjQ0Cj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL21zbS9kcC9kcF9kaXNwbGF5LmMKPiArKysgYi9kcml2ZXJzL2dw
dS9kcm0vbXNtL2RwL2RwX2Rpc3BsYXkuYwo+IEBAIC0xMTUsNiArMTE1LDggQEAgc3RhdGljIGNv
bnN0IHN0cnVjdCBtc21fZHBfZGVzYyBtc21fZHBfZGVzY19zYTg3NzVwW10gPSB7Cj4gIAl7IC5p
b19zdGFydCA9IDB4MGFmNWMwMDAsIC5pZCA9IE1TTV9EUF9DT05UUk9MTEVSXzEsIC53aWRlX2J1
c19zdXBwb3J0ZWQgPSB0cnVlIH0sCj4gIAl7IC5pb19zdGFydCA9IDB4MjIxNTQwMDAsIC5pZCA9
IE1TTV9EUF9DT05UUk9MTEVSXzAsIC53aWRlX2J1c19zdXBwb3J0ZWQgPSB0cnVlIH0sCj4gIAl7
IC5pb19zdGFydCA9IDB4MjIxNWMwMDAsIC5pZCA9IE1TTV9EUF9DT05UUk9MTEVSXzEsIC53aWRl
X2J1c19zdXBwb3J0ZWQgPSB0cnVlIH0sCj4gKwl7IC5pb19zdGFydCA9IDB4MDhkNTQwMDAsIC5p
ZCA9IE1TTV9EUF9DT05UUk9MTEVSXzAsIC53aWRlX2J1c19zdXBwb3J0ZWQgPSB0cnVlIH0sCj4g
Kwl7IC5pb19zdGFydCA9IDB4MDhkNWMwMDAsIC5pZCA9IE1TTV9EUF9DT05UUk9MTEVSXzEsIC53
aWRlX2J1c19zdXBwb3J0ZWQgPSB0cnVlIH0sCj4gIAl7fQo+ICB9OwoKW1NldmVyaXR5OiBMb3dd
ClNob3VsZCBOb3JkIGhhdmUgaXRzIG93biBtc21fZHBfZGVzY19ub3JkIHRhYmxlIGFuZCBxY29t
LG5vcmQtZHAgZW50cnkgaW4KbXNtX2RwX2R0X21hdGNoIGluc3RlYWQgb2YgYXBwZW5kaW5nIGl0
cyBNRFNTMSBhZGRyZXNzZXMgdG8KbXNtX2RwX2Rlc2Nfc2E4Nzc1cD8KCkV2ZXJ5IG90aGVyIHRh
YmxlIGluIGRwX2Rpc3BsYXkuYyBjb3ZlcnMgYSBzaW5nbGUgU29DIG1lbW9yeSBtYXAsIGV2ZW4g
d2hlbgpTb0NzIHNoYXJlIGJhc2UgYWRkcmVzc2VzLiAgU2luY2UgbXNtX2RwX2Rpc3BsYXlfZ2V0
X2Rlc2MoKSBtYXRjaGVzIHN0cmljdGx5Cm9uIGFic29sdXRlIHJlcy0+c3RhcnQsIGFuIHVubW9k
aWZpZWQgcWNvbSxzYTg3NzVwLWRwIGRyaXZlciBjYW5ub3QgcHJvYmUKTm9yZCBNRFNTMSBhbnl3
YXksIHNvIHRoZXJlIGlzIG5vIGNvbXBhdGliaWxpdHkgZ2FpbiBmcm9tIHNoYXJpbmcgdGhlIHRh
YmxlLgoKQ29uZmxhdGluZyB0aGUgdHdvIFNvQ3MgbGVhdmVzIG1zbV9kcF9kZXNjX3NhODc3NXAg
d2l0aCBub24tU0E4Nzc1UCBhZGRyZXNzZXMKYW5kIHJpc2tzIHJlZ3Jlc3Npb25zIGlmIHBlci1T
b0MgY2FwYWJpbGl0aWVzIG9yIGFkZHJlc3MgbWFwcyBkaXZlcmdlIGxhdGVyLgpUaGUgRFQgYmlu
ZGluZyBhbHJlYWR5IGRlZmluZXMgcWNvbSxub3JkLWRwIGFoZWFkIG9mIHFjb20sc2E4Nzc1cC1k
cC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvMjAyNjEyMDMtbm9yZC1kcnYtZHQtdjQtMC1hODk5ZDIzYWYwN2FAb3NzLnF1YWxjb21tLmNv
bT9wYXJ0PTgKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXBoeQo=
