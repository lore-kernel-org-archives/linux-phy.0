Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083C9606A337
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XpiJIK7a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOcJI9v7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z7XZeFMPQwdzr1K7mYbqDhSO0oQp+ABqZaZXuFCf5Q4=; b=XpiJIK7agNxyRQWO3F56JE1V7e
	5/A6rHLICluGP0brg4A3jMq+Q/1tJ0QTkr6Fw5xoQSjyrgoCQUZJTmlPs/75YKGx+jgzZUi06TYsk
	FxHGcnDD2iUTClO2h8uzijXJw0etydN7kQ6wiRIjLqVmNuye4acrYX7zrTn5HSVkIDOwLm91sNE19
	qHjdutKA2aiLalyyIMD95/Qh3faT4xuZthyyAQcj7sMCx297cwFrutfHLEMTdntZ3YxAR3M1H30WK
	4I5Chb2BVMTaHN0KZ2hxQtJ1XMNRg7DrKgvFGMEY3jX9SDGHWxYHK8F4JpTXZxYLjeZkD9cpghwnR
	nxlHN7aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCV-0000000Gq7P-3GGv;
	Thu, 17 Dec 2026 13:07:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCS-0000000Gq6t-3gpR
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:07:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 715C5609CB;
	Thu, 17 Dec 2026 13:07:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0311F00936;
	Thu, 17 Dec 2026 13:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512831;
	bh=npiJ0oZlA/L2UPdcdjSipaR6+KMjLSROLLSyKkgmmOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BOcJI9v7nHRfhP1Mtpen/zfpddpaIT0v3UyFGBxioOQZmcVDE3ROssHwI4PfRUR2u
	 4K56qiXvrUipRToviuipWuVLbSHgTRtthM8bXJweVzmocac5xVX0haJSSPEad0D1rd
	 cUmpfH88GyB5bhETZS2mgUlyZCGYSoIKYFRX0ivBFOqXOgmsOJSWCp5FI+aHf97h4p
	 utSDjItp7GFGQtp/aIjfsMcOzP3OiUp6yY0e2aSf+QEL+I1gKV1QcGkS7kEpMRS3IG
	 CGr5ApQwigO3OhRN7FeCYZP9CObE5ztTqKO+fH8MzszFIzthk9pAz7OtNGWbeWfH77
	 RoUHTvyUaKndg==
Message-ID: <sashiko-outbox-275295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v9-1-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-1-d3562462dfc1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:07:10 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tOiBjb21taXQg
bWVzc2FnZSBjbGFpbXMgdG8gYWRkIGV4aXN0aW5nIERQIENPTSB2OAogIGhlYWRlcgotLQoKY29t
bWl0IDNmYzBhNzc4ZDU0Y2JkMDE5MWQ5ZmFmYzdlNTJhODI3ZGJmNTg3ZmYKQXV0aG9yOiBSaXRl
c2ggS3VtYXIgPHJpdGVzaC5rdW1hckBvc3MucXVhbGNvbW0uY29tPgoKPiBwaHk6IHF1YWxjb21t
OiBxbXAtY29tYm86IEFkZCBEUCBDT00gdjggaGVhZGVyIGFuZCBmaXggcmVnaXN0ZXIgbGF5b3V0
Cj4KPiBBZGQgdGhlIG5ldyBEUC1zcGVjaWZpYyBRU0VSREVTIENPTSB2OCBoZWFkZXIgZmlsZSBh
bmQgdXBkYXRlIHRoZQo+IHJlZ2lzdGVyIGxheW91dCB0byB1c2UgRFAtc3BlY2lmaWMgc3RhdHVz
IHJlZ2lzdGVyIG9mZnNldHMgZm9yCj4gQ19SRUFEWV9TVEFUVVMgYW5kIENNTl9TVEFUVVMgcmVn
aXN0ZXJzLgo+Cj4gU2lnbmVkLW9mZi1ieTogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3Nz
LnF1YWxjb21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBNYWhhZGV2YW4gUCA8bWFoYWRldmFuLnBA
b3NzLnF1YWxjb21tLmNvbT4KPiBBY2tlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5p
dmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KPiBGaXhlczogNWIyODk5MTM5NTli
ICgicGh5OiBxdWFsY29tbTogcW1wLWNvbWJvOiBVcGRhdGUgUU1QIFBIWSB3aXRoIEdseW11ciBz
ZXR0aW5ncyIpCj4gUmV2aWV3ZWQtYnk6IEtvbnJhZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3Nz
LnF1YWxjb21tLmNvbT4KPiBSZXZpZXdlZC1ieTogQWJlbCBWZXNhIDxhYmVsLnZlc2FAb3NzLnF1
YWxjb21tLmNvbT4KPiBUZXN0ZWQtYnk6IEplZmYgUm9hY2ggPGplZmYucm9hY2gwQGdtYWlsLmNv
bT4gIyBIUCBPbW5pQm9vayBYIDE2IChNYWh1YSkKPiBUZXN0ZWQtYnk6IEx1a2UgTWFja2VuIDxs
dWtlQHBob3JleC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogTmFiaWdlIEFhbGEgPG5hYmlnZS5hYWxh
QG9zcy5xdWFsY29tbS5jb20+CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBzdWJqZWN0IGFu
ZCBjb21taXQgbWVzc2FnZSBiZSB1cGRhdGVkIHRvIHNheSB0aGF0IHRoaXMgcGF0Y2gKaW5jbHVk
ZXMgdGhlIGV4aXN0aW5nIHBoeS1xY29tLXFtcC1xc2VyZGVzLWRwLWNvbS12OC5oIGhlYWRlciBy
YXRoZXIgdGhhbgphZGRpbmcgYSBuZXcgaGVhZGVyIGZpbGU/CgpUaGUgZGlmZiBvbmx5IGFkZHMg
YW4gI2luY2x1ZGUgZGlyZWN0aXZlIHRvIHBoeS1xY29tLXFtcC1jb21iby5jOyB0aGUgaGVhZGVy
CmZpbGUgaXRzZWxmIHdhcyBhbHJlYWR5IGFkZGVkIGluIGNvbW1pdCAyMTJjZGVkY2FjMTEgKCJw
aHk6IHFjb20tcW1wOgpxc2VyZGVzLWNvbTogQWRkIHY4IERQLXNwZWNpZmljIHFzZXJkZXMgcmVn
aXN0ZXIgb2Zmc2V0cyIpLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNy1nbHltdXItcGh5LXYzLXY5LTAtZDM1NjI0NjJkZmMx
QG9zcy5xdWFsY29tbS5jb20/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51
eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1waHkK
