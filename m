Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9A8606A682
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 08:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kWUnqYQf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDmdG7Sx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jGYIrfCKKRJGvmvmhihR4roH/0En3M5ts502XexKCm0=; b=kWUnqYQfMQKC9Kvx3zk2HgJPgj
	dQFSlsSDc6vC5HaUa8SX0apaDJNsF86XLuGufYusF/+nHmBviEaiWmU9S1iFg28Duuehqeqsrm3yW
	8Imj2Z8GApyw8yBd7YwGY4uMdsd/525s+QCMmE5vxs/GySC+Bf9jKmxTWVlM1bP8hilPv5DxNCwLd
	9QmUg0fQrDEGqp1hSEG8zYahJYTYALJAmW6wvV7k8jwLYjrS7DYktverJZiOVBuzDFb3dcpz8VEn8
	fs7BZP/MfJ5dgq5z+e9mkKfavz2xkYO+JOJ5NPCdg4JMnLnhsJcynX+LXQUaf2x+M9zjXHf9Mgb+g
	FhkMjpow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiokj-00000005BUc-2S7L;
	Wed, 30 Dec 2026 08:09:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioki-00000005BUW-28N5
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 08:09:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFDCD618A5;
	Wed, 30 Dec 2026 08:09:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC9E1F000E4;
	Wed, 30 Dec 2026 08:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618183;
	bh=S33lPRVe3qTTmE1Vj4OjG5NhKu5APCVDAUb3EoCohZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDmdG7SxKpEmktGixmUvuge1YeP8ZstTHwwcacncmxLPDBrKjO0pK34rP5Ynqwgbm
	 9eNbTx4X+Iwo3ERpAYYA4GzZO7cTWgpJHwDL/qrlI6POuLVKRJ80ZBntZedSaPW4qK
	 B7aDzl+HncW2uZ8yVt9hnnotEy+5dg2vkFZEsam8X3l+ilpQpvgetMBn4UEAWBX4pt
	 3G4zWnAG+XTa41mRa3WtdZMyHHDXCiGPTMIqzExocGpj1Im0IPSCHzxO6NHHAH7Hr3
	 P5xS9IiDp9UwpQYAzOHq0WFQ8kGCi0nftu1APDrYa6ZgaI8658RD07rYIM8R/N0+KR
	 AI8MOYlqxQ1gw==
Message-ID: <sashiko-outbox-292459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] phy: qcom: qmp-pcie: Add QREF supply for SC8280XP
 PHYs
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-1-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
 <20261230-sc8280xp-pcie-qref-v1-1-82fab6b9f286@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:09:42 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tOiBxbXAtcGNp
ZTogbWlzc2luZyBGaXhlcyB0cmFpbGVycyBmb3IgU0M4MjgwWFAgUVJFRgogIGJ1ZyBmaXgKLS0K
CmNvbW1pdCBjZGRjMmExNWE2NTE2MWVlMTgwNzkyOTNmODEwZTEwNTIxYjMyMjA5CkF1dGhvcjog
WGlsaW4gV3UgPHNvcGhvbkByYWR4YS5jb20+Cgo+IHBoeTogcWNvbTogcW1wLXBjaWU6IEFkZCBR
UkVGIHN1cHBseSBmb3IgU0M4MjgwWFAgUEhZcwo+Cj4gT24gU0M4MjgwWFAgdGhlIHJlZmVyZW5j
ZSBjbG9jayBvZiB0aGUgUENJZSBQSFlzIGlzIGRpc3RyaWJ1dGVkIHRocm91Z2gKPiB0aGUgUVJF
Ri9yZWZnZW4gYmxvY2tzLCB3aGljaCBhcmUgcG93ZXJlZCBieSBhIDAuOVYgc3VwcGx5IHRoYXQg
aXMKPiBzZXBhcmF0ZSBmcm9tIHRoZSB2ZGRhLXBoeSBhbmQgdmRkYS1wbGwgc3VwcGxpZXMuIFRo
ZSBXaW5kb3dzIGZpcm13YXJlCj4gdm90ZXMgZm9yIHRoaXMgc3VwcGx5IChWUkVHX0w5RCBvbiB0
aGUgcmVmZXJlbmNlIGRlc2lnbnMpIGZvciBldmVyeQo+IFBDSWUgaW5zdGFuY2UsIGJ1dCBMaW51
eCBjdXJyZW50bHkgb25seSBkZXNjcmliZXMgdmRkYS1waHkgYW5kCj4gdmRkYS1wbGwuCj4KPiBP
biB0aGUgcmVmZXJlbmNlIGRlc2lnbnMgdGhlIHNhbWUgc3VwcGx5IGFsc28gcG93ZXJzIHRoZSBV
U0IwIFBIWXMsIHNvCj4gaXQgdHlwaWNhbGx5IGhhcHBlbnMgdG8gYmUgZW5hYmxlZCBhcyBsb25n
IGFzIFVTQjAgaXMgYWN0aXZlLiBXaGVuIHRoZQo+IFVTQjAgY29udHJvbGxlciBpcyB0b3JuIGRv
d24sIGUuZy4gYnkgdGhlIGR3YzMtcWNvbSBzaHV0ZG93biBoYW5kbGVyCj4gb24gcmVib290IG9y
IGJ5IHVuYmluZGluZyB0aGUgZHJpdmVyLCB0aGUgc3VwcGx5IGlzIHN3aXRjaGVkIG9mZiB3aGls
ZQo+IGEgUENJZSBsaW5rIG1heSBzdGlsbCBiZSBpZGxlIGluIEFTUE0gTDEuMi4gVGhlIG5leHQg
YXR0ZW1wdCB0byBleGl0Cj4gTDEuMiB0aGVuIGZhaWxzLCB0aGUgcGVuZGluZyByZXF1ZXN0IGVu
ZHMgaW4gYSBjb21wbGV0aW9uIHRpbWVvdXQgYW5kCj4gdGhlIENQVSB0YWtlcyBhIGZhdGFsIGFz
eW5jaHJvbm91cyBTRXJyb3I6Cj4KPiAgIFNFcnJvciBJbnRlcnJ1cHQgb24gQ1BVMSwgY29kZSAw
eDAwMDAwMDAwYmUwMDAwMTEgLS0gU0Vycm9yCj4gICAuLi4KPiAgIEtlcm5lbCBwYW5pYyAtIG5v
dCBzeW5jaW5nOiBBc3luY2hyb25vdXMgU0Vycm9yIEludGVycnVwdAo+Cj4gSXQgYWxzbyBwcmV2
ZW50cyB0aGUgbGluayBmcm9tIGVudGVyaW5nIEwyIGluIHRoZSBzaHV0ZG93biBwYXRoOgo+Cj4g
ICBxY29tLXBjaWUgMWMwMDAwMC5wY2llOiBUaW1lb3V0IHdhaXRpbmcgZm9yIEwyIGVudHJ5ISBM
VFNTTTogMHgxNAo+Cj4gVXNlIHRoZSByZWd1bGF0b3IgbGlzdCB3aXRoIHRoZSB2ZGRhLXFyZWYg
c3VwcGx5LCB3aGljaCBpcyBhbHJlYWR5Cj4gYWxsb3dlZCBieSB0aGUgYmluZGluZywgZm9yIHRo
ZSBTQzgyODBYUCBQSFlzLCBzbyB0aGF0IHRoZSBzdXBwbHkgY2FuCj4gYmUgZGVzY3JpYmVkIGlu
IERUIGFuZCBpcyBrZXB0IGVuYWJsZWQgd2hpbGUgYSBQSFkgaXMgaW4gdXNlLgo+Cj4gU2lnbmVk
LW9mZi1ieTogWGlsaW4gV3UgPHNvcGhvbkByYWR4YS5jb20+CgpbU2V2ZXJpdHk6IExvd10KVGhp
cyBmaXhlcyBmYXRhbCBTRXJyb3IgcGFuaWNzIGFuZCBMMiBlbnRyeSB0aW1lb3V0cyBvbiBTQzgy
ODBYUCB3aGVuCnRoZSBzaGFyZWQgUVJFRiBzdXBwbHkgaXMgdHVybmVkIG9mZi4gIFNob3VsZCB0
aGlzIGluY2x1ZGUgRml4ZXMgdGFncwpmb3IgdGhlIGNvbW1pdHMgdGhhdCBhZGRlZCB0aGUgU0M4
MjgwWFAgUENJZSBQSFkgY29uZmlndXJhdGlvbnM/CgogIEZpeGVzOiBkMGE4NDZiYTI4ZGQgKCJw
aHk6IHFjb20tcW1wLXBjaWU6IGFkZCBzdXBwb3J0IGZvciBzYzgyODB4cCIpCiAgRml4ZXM6IDZj
MzdhMDJiMjUxOCAoInBoeTogcWNvbS1xbXAtcGNpZTogYWRkIHN1cHBvcnQgZm9yIHNjODI4MHhw
IDQtbGFuZSBQSFlzIikKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMzAtc2M4MjgweHAtcGNpZS1xcmVmLXYxLTAtODJmYWI2Yjlm
Mjg2QHJhZHhhLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
