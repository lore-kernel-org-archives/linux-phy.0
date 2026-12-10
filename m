Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CCA606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 08:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4OBhBsQ6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqImfm8z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t/I6+ZvP/qOV4jZcB5o+bdtw1yxXU9L4BeEk1OG3nJ8=; b=4OBhBsQ6L6x5pb/7N61HMRiXLm
	fw/2VXuszjZSXuxkZSFKQAG6c/wW4Cdmv53tic8uaUXw8ADLfJCQxHHBWiRAbaOY8iZJ0gwG0JMcX
	BeNkTGQ7tHuXPkZuvDWc3FHU/3W53s51zeDVxqa3XZFxLSLlCYy7LPnlGriSFByEfnWE8y9f9bS8P
	5aK+0YqFNmzTs27l6SDdM/vohTQxLxLDUJ3RnnW9sFlh9SO2fWtoulNriWe+SV5ozsCAGz8ATtxD8
	IapbkgNiyJMJn/ZgelLv9alsmCMqy0ijp7Fjhe2NhgJcReePQugZP56ey5nZZMJr2+NFl0OZKxCX2
	LuWMNzGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZFK-0000000E6SU-1f6m;
	Thu, 10 Dec 2026 08:11:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZFI-0000000E6S1-1diI
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 08:11:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4595C61242;
	Thu, 10 Dec 2026 08:11:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27FE1F00936;
	Thu, 10 Dec 2026 08:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890279;
	bh=DoBnXbhWHYWn0FFEL2siryXJZ9uwgl5ZEQCA3JWetQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MqImfm8zstX8l4UMACwsHxhI8UYVIo9x70xn/qYodIpdoDEldq0y5ZV/eg0bNG14s
	 XNS+iY1uwAVH8iVGfFrDTvxToUuIFWZbVbttE75RWwkyTsA9MpMv8QzFUIlT5c5YEP
	 L7A+JI0vDsKsZEWzVo9kZF8m31meBjw1R3qnUVYVBF8Y3LXD6+SNsKrb8/yi/UsYMk
	 q386gXA34m1TjI6pzskFkJ69ukq3SyjVtn/kRIvuu9nbDFycBEHkeCLrr+k86JWi8/
	 dvvNwYyadRUiANjonExqYVCuuxCkA8zww72M1KUny63y/5tBzlfp/GLQTICaqA1Y4K
	 q0O9RNU5Ap/1w==
Message-ID: <sashiko-outbox-260491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: phy: rockchip: pcie3: add per-port
 internal refclk
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210075821.3039234-2-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
 <20261210075821.3039234-2-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:11:18 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBwaHk6
IHJvY2tjaGlwOiBkaXNhbGxvdyBSSzM1ODggaW50ZXJuYWwtcmVmY2xrCiAgcHJvcHMgb24gUksz
NTY4Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTogcm9ja2NoaXA6IFJLMzU4OCBjbG9ja3Mgc2No
ZW1hIGFsbG93cyBwYXJ0aWFsCiAgcmVmX2FsdCBwYWlycwotLQoKY29tbWl0IGUyMzg1ZDAwNDdl
OTQ5YWEwNjc1OTgzNzM5YzRlMjcyNTBhMjY0MWIKQXV0aG9yOiBTaGF3biBMaW4gPHNoYXduLmxp
bkByb2NrLWNoaXBzLmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IHJvY2tjaGlwOiBwY2llMzogYWRk
IHBlci1wb3J0IGludGVybmFsIHJlZmNsawoKVGhpcyBjb21taXQgYWRkcyB0aGUgcm9ja2NoaXAs
cG9ydDAtdXNlLWludGVybmFsLXJlZmNsayBhbmQKcm9ja2NoaXAscG9ydDEtdXNlLWludGVybmFs
LXJlZmNsayBib29sZWFuIHByb3BlcnRpZXMgdG8gdGhlIFJvY2tjaGlwClBDSWUzIFBIWSBiaW5k
aW5nLCBhbmQgZXh0ZW5kcyB0aGUgUkszNTg4IGNsb2NrIGxpc3QgdG8gYWxsb3cgdGhlIGZvdXIK
UEhZMC9QSFkxIHJlZl9hbHRfY2xrIGdhdGUgY2xvY2tzIGFsb25nc2lkZSBwY2xrLgoKPiBkaWZm
IC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9yb2NrY2hpcCxw
Y2llMy1waHkueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcm9j
a2NoaXAscGNpZTMtcGh5LnlhbWwKPiBpbmRleCA1NTQyMTFkMjIwNzdkLi5kNTZjZTZlZWNjZDMz
IDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcm9j
a2NoaXAscGNpZTMtcGh5LnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvcGh5L3JvY2tjaGlwLHBjaWUzLXBoeS55YW1sCgpbIC4uLiBdCgo+IEBAIC02Nyw2ICs2
NywyMiBAQCBwcm9wZXJ0aWVzOgo+ICAgICAgICBtaW5pbXVtOiAwCj4gICAgICAgIG1heGltdW06
IDEKPiAgCj4gKyAgcm9ja2NoaXAscG9ydDAtdXNlLWludGVybmFsLXJlZmNsazoKPiArICAgIGRl
c2NyaXB0aW9uOgo+ICsgICAgICBVc2UgdGhlIFBIWSBpbnRlcm5hbCByZWZlcmVuY2UgY2xvY2sg
Zm9yIHBvcnQgMCAobGFuZXMgMC8xKSBpbnN0ZWFkIG9mCj4gKyAgICAgIHRoZSBleHRlcm5hbCBy
ZWZlcmVuY2UgY2xvY2suIFRoaXMgaXMgb25seSBtZWFuaW5nZnVsIG9uIGEKPiArICAgICAgc2Vw
YXJhdGUtcmVmZXJlbmNlLWNsb2NrIChlLmcuIFNSTlMpIGFyY2hpdGVjdHVyZSwgaS5lLiB3aGVu
IGJvdGggbGFuZXMKPiArICAgICAgb2YgdGhlIHBvcnQgYXJlIG5vdCBpbiBSWCBjb21tb24gcmVm
ZXJlbmNlIGNsb2NrIG1vZGUuCj4gKyAgICB0eXBlOiBib29sZWFuCj4gKwo+ICsgIHJvY2tjaGlw
LHBvcnQxLXVzZS1pbnRlcm5hbC1yZWZjbGs6Cj4gKyAgICBkZXNjcmlwdGlvbjoKPiArICAgICAg
VXNlIHRoZSBQSFkgaW50ZXJuYWwgcmVmZXJlbmNlIGNsb2NrIGZvciBwb3J0IDEgKGxhbmVzIDIv
MykgaW5zdGVhZCBvZgo+ICsgICAgICB0aGUgZXh0ZXJuYWwgcmVmZXJlbmNlIGNsb2NrLiBUaGlz
IGlzIG9ubHkgbWVhbmluZ2Z1bCBvbiBhCj4gKyAgICAgIHNlcGFyYXRlLXJlZmVyZW5jZS1jbG9j
ayAoZS5nLiBTUk5TKSBhcmNoaXRlY3R1cmUsIGkuZS4gd2hlbiBib3RoIGxhbmVzCj4gKyAgICAg
IG9mIHRoZSBwb3J0IGFyZSBub3QgaW4gUlggY29tbW9uIHJlZmVyZW5jZSBjbG9jayBtb2RlLgo+
ICsgICAgdHlwZTogYm9vbGVhbgoKW1NldmVyaXR5OiBMb3ddClNob3VsZCByb2NrY2hpcCxwb3J0
MC11c2UtaW50ZXJuYWwtcmVmY2xrIGFuZApyb2NrY2hpcCxwb3J0MS11c2UtaW50ZXJuYWwtcmVm
Y2xrIGJlIGRpc2FsbG93ZWQgb24Kcm9ja2NoaXAscmszNTY4LXBjaWUzLXBoeT8KClBlciByb2Nr
Y2hpcF9wM3BoeV9yazM1NjhfaW5pdCgpLCBSSzM1NjggaGFzIG9ubHkgdHdvIGxhbmVzICgwLzEp
IGFuZApkb2VzIG5vdCBzdXBwb3J0IGludGVybmFsIHJlZmNsaywgc28gZHRic19jaGVjayB3aWxs
IHNpbGVudGx5IGFjY2VwdApSSzM1ODgtb25seSBwcm9wZXJ0aWVzIG9uIFJLMzU2OCBub2Rlcy4g
IFNldHRpbmcgYm90aCBwcm9wZXJ0aWVzIHRvIGZhbHNlCmluIHRoZSBhbGxPZiBlbHNlIGJyYW5j
aCB3b3VsZCBwcmV2ZW50IHRoaXMuCgpbIC4uLiBdCgo+IEBAIC04OCwxNCArMTA0LDIxIEBAIGFs
bE9mOgo+ICAgICAgdGhlbjoKPiAgICAgICAgcHJvcGVydGllczoKPiAgICAgICAgICBjbG9ja3M6
Cj4gLSAgICAgICAgICBtYXhJdGVtczogMQo+ICsgICAgICAgICAgbWluSXRlbXM6IDEKPiArICAg
ICAgICAgIG1heEl0ZW1zOiA1Cj4gICAgICAgICAgY2xvY2stbmFtZXM6Cj4gKyAgICAgICAgICBt
aW5JdGVtczogMQo+ICAgICAgICAgICAgaXRlbXM6Cj4gICAgICAgICAgICAgIC0gY29uc3Q6IHBj
bGsKPiArICAgICAgICAgICAgLSBjb25zdDogcGh5MF9yZWZfYWx0X3AKPiArICAgICAgICAgICAg
LSBjb25zdDogcGh5MF9yZWZfYWx0X20KPiArICAgICAgICAgICAgLSBjb25zdDogcGh5MV9yZWZf
YWx0X3AKPiArICAgICAgICAgICAgLSBjb25zdDogcGh5MV9yZWZfYWx0X20KCltTZXZlcml0eTog
TG93XQpEb2VzIGFsbG93aW5nIGFueSBwcmVmaXggb2YgMSB0byA1IGNsb2NrcyBvbiBSSzM1ODgg
bGV0IGR0YnNfY2hlY2sgYWNjZXB0CnNwbGl0IGRpZmZlcmVudGlhbCBwYWlycz8KClRoZSBmb3Vy
IHJlZl9hbHQgZ2F0ZXMgaW4gcmszNTg4X2Nsa19icmFuY2hlcyBmb3JtIHR3byBmaXhlZCBkaWZm
ZXJlbnRpYWwKUC9NIHBhaXJzLCBzbyAyLWNsb2NrIGFuZCA0LWNsb2NrIGxpc3RzIGFyZSBwaHlz
aWNhbGx5IGludmFsaWQsIGFuZCB0aGUKbWluSXRlbXMvbWF4SXRlbXMgYm91bmRzIGhlcmUgYWxz
byBkdXBsaWNhdGUgdGhlIHRvcC1sZXZlbCBjbG9ja3MKcHJvcGVydGllcy4KCldpdGggbWluSXRl
bXM6IDEsIGEgbm9kZSBjYW4gYWxzbyBzZXQgYW4gaW50ZXJuYWwtcmVmY2xrIHByb3BlcnR5IHdp
dGhvdXQKdGhlIHJlZl9hbHQgY2xvY2tzIChsZWF2aW5nIHRob3NlIGdhdGVzIGRpc2FibGVkKSBv
cgpyb2NrY2hpcCxyeC1jb21tb24tcmVmY2xrLW1vZGUuICBVc2luZyBvbmVPZiBmb3IgMSBvciA1
IGNsb2NrcyBhbmQKcmVxdWlyaW5nIGFsbCA1IHdoZW4gYW4gaW50ZXJuYWwtcmVmY2xrIHByb3Bl
cnR5IGlzIHNldCB3b3VsZCBmaXggdGhpcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAwNzU4MjEuMzAzOTIzNC0xLXNoYXdu
LmxpbkByb2NrLWNoaXBzLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0Cmxp
bnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
