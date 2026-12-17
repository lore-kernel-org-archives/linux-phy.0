Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200D9606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q0vOH5Z1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyWazrx+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r9XMQZIs4bG60chyJjg2354DVXPUabPeYVQ+Xu26H9E=; b=Q0vOH5Z1+e2f97oNEQas3o0iuz
	CvRfF/iBwlZTnCWHW3IqCrNUDPXC9/FiU4nxfBYozLkCo16xOM3oDOp4XG6IafNnZcdyYSLs43kML
	CJXIkHk+mlJto9kKzoQEOoT9o41CGBVs+7IzFEGDV62FN/fmYyaERb3NbOKtLcTTzF/B7dKLh0Jjo
	3x8JZZt+wfXQ0WlRd+awkqxKG2fCXDohDmygIDACC7RJ2UJDeNTplQKkyOlHyPDFL0sQg6E9gOG/z
	TVk45X16MZFJFH0O7a6f52e/8DZRtBHmBguoSHVKChpzOUsIBB1Wa1c3lUhg1sMX/fwrTnH3LYUfv
	BbthWMiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCE-0000000Gq5O-32qU;
	Thu, 17 Dec 2026 13:06:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCB-0000000Gq5A-3LKJ
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:06:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D8DE4018B;
	Thu, 17 Dec 2026 13:06:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B2F1F00936;
	Thu, 17 Dec 2026 13:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512815;
	bh=y2k2EF42KdVJAY2Ihj6BALGpf52iwgRjmbSF11QH/F0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GyWazrx+z03LGjPMSFoIyKOV8Ur92JIzZmvqAiVJMiZmxaAV4vhSbW4qL23FUmYm9
	 pFq0QhB//Wl73QZeeA+3SXgP6ZW6MzZI1GAIsAQAaHCueil8W7hKjGt8wUlCcVd/wX
	 scjCyl6mqVWZSRK10eaXOj+dplAscT07LzVEVhxknKq7qo3VcVJ5+u9ttYBBx24jWK
	 05HYJNgY5xcCy3q/ZJL/4QiZnNG7uTE3+Pf1r47n0y78P/kVwTvlU8elxb629h7NNt
	 STBCdbGwP52DiwNUUibQBlsuLXPLtAJ51IEVpHF/iMMVqFNqCb3uzbeEL1LM5iwlN7
	 VPZ9HVTkpikbw==
Message-ID: <sashiko-outbox-275294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/10] phy: qualcomm: qmp-combo: Add
 hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v9-5-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-5-d3562462dfc1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:06:54 +0000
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXFtcC1jb21i
bzogY29tbWl0IG1lc3NhZ2UgZmFsc2VseSBjbGFpbXMgYWxsIERQIFBIWQogIGNmZ3MgcG9wdWxh
dGVkCi0tCgpjb21taXQgM2NmNzhhMTJiOTk4MGU1NzVhZjVlYmZiMWRjN2ZmZmI2MjM5YmViNQpB
dXRob3I6IFJpdGVzaCBLdW1hciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6
IHF1YWxjb21tOiBxbXAtY29tYm86IEFkZCBoYXJkd2FyZS1zcGVjaWZpYyBkcF9hdXhfY2ZnMiBh
bmQgZHBfcGh5X2NmZzEgZmllbGRzCgpUaGlzIGNvbW1pdCBhZGRzIGRwX2F1eF9jZmcyIGFuZCBk
cF9waHlfY2ZnMSBmaWVsZHMgdG8gc3RydWN0IHFtcF9waHlfY2ZnCmFsb25nIHdpdGggVjQ1NiBh
bmQgVjggcmVnaXN0ZXIgY29uc3RhbnRzLCBhbmQgaW5pdGlhbGl6ZXMgdGhlbSBpbiB0aGUgVjQ1
NgphbmQgR2x5bXVyIERQIFBIWSBjb25maWd1cmF0aW9ucy4KCj4gUG9wdWxhdGUgdGhlIG5ldyBm
aWVsZHMgaW4gYWxsIGV4aXN0aW5nIERQIFBIWSBjZmcgc3RydWN0dXJlczoKCltTZXZlcml0eTog
TG93XQpTaG91bGQgdGhpcyBzYXkgVjQ1NiBhbmQgVjggRFAgUEhZIGNmZyBzdHJ1Y3R1cmVzIHJh
dGhlciB0aGFuIGFsbCBleGlzdGluZwpvbmVzPyAgc2M3MTgwX3VzYjNkcHBoeV9jZmcsIHNkbTg0
NV91c2IzZHBwaHlfY2ZnLCBhbmQgc202MzUwX3VzYjNkcHBoeV9jZmcKYXJlIGFsc28gRFAgUEhZ
IGNvbmZpZ3MgYW5kIGFyZSBsZWZ0IHVuc2V0IHNpbmNlIHRoZSBWMyBEUCBjYWxsYmFja3MgZG8g
bm90CnVzZSBkcF9hdXhfY2ZnMiBvciBkcF9waHlfY2ZnMS4KCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTctZ2x5bXVyLXBoeS12
My12OS0wLWQzNTYyNDYyZGZjMUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NQoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
